From: "MarcelCoding" <MarcelCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ca: set {NIX_,}SSL_CERT_FILE
Date: Sat, 14 Nov 2026 13:34:57 +0000
Message-ID: <578494.c6878053973@nixpkgs.nixlore.dev>
In-Reply-To: <578494@nixpkgs.nixlore.dev>
References: <578494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578494#issuecomment-6878053973
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thx, @SuperSandro2000 fix actually not only fixes the override of `Environment` but also of `EnvironmentFile`:

**(ofc this still has the issue that we set both variables and the application may prefere the one the user did not override)**

```nix
systemd.units."service.d/10-SSL_CERT_FILE.conf".text = lib.mkForce "";
systemd.globalEnvironment.NIX_SSL_CERT_FILE = "hallo";
systemd.services.test = {
  wantedBy = [ "default.target" ];
  serviceConfig.EnvironmentFile = pkgs.writeText "env" "NIX_SSL_CERT_FILE=test";
  script = ''
    echo "$NIX_SSL_CERT_FILE"
  '';
};

```
```
[root@test-vm:~]# systemctl cat test
# /etc/systemd/system/test.service -> /nix/store/4dryg1v485hgn604rxjhxz3zj0vifwgh-unit-test.service/test.service
[Unit]

[Service]
Environment="LOCALE_ARCHIVE=/nix/store/rbvrn9kch96rr5nm7jdp3913d51nm09g-glibc-locales-2.44-57/lib/locale/locale-archive"
Environment="NIX_SSL_CERT_FILE=hallo"
Environment="PATH=/nix/store/a50ml7za6h61m4mv4cdbvkl33c6sx5yn-coreutils-9.12/bin:/nix/store/5zsc280i2i7bqgjn7kln87w1ss6li22f-findutils-4.11.0/bin:/nix/store/5sgjjiqn90zmvlvlgadw7ss00nn3hpjb-gnugrep-3.12/bin:/nix/store/x275j18p7dx6kv7vfj>
Environment="TZDIR=/nix/store/s92hlmg73b3zlw38dfgm13v9cah2bm80-tzdata-2026f/share/zoneinfo"
EnvironmentFile=/nix/store/d5h4yxlcy9aialjwd1n5m99ymm6sllx8-env
ExecStart=/nix/store/h6wyql7msi7fvhbvkckdk2k23zjpax2f-unit-script-test-start/bin/test-start

[Install]
WantedBy=default.target

# /nix/store/w7c6jv0qdhcyw5gvfgv5726g03mv3inx-unit-service.d-10-SSL_CERT_FILE.conf/service.d/10-SSL_CERT_FILE.conf is a mask.


[root@test-vm:~]# systemctl status test
○ test.service
     Loaded: loaded (/etc/systemd/system/test.service; enabled; preset: ignored)
    Drop-In: /nix/store/w7c6jv0qdhcyw5gvfgv5726g03mv3inx-unit-service.d-10-SSL_CERT_FILE.conf/service.d
             └─10-SSL_CERT_FILE.conf
     Active: inactive (dead) since Sat 2026-11-14 13:32:58 UTC; 39s ago
   Duration: 34ms
 Invocation: 6a01adde71ba428b8f6193f2038ae04a
    Process: 545 ExecStart=/nix/store/h6wyql7msi7fvhbvkckdk2k23zjpax2f-unit-script-test-start/bin/test-start (code=exited, status=0/SUCCESS)
   Main PID: 545 (code=exited, status=0/SUCCESS)
         IP: 0B in, 0B out
         IO: 0B read, 0B written
   Mem peak: 2.6M
        CPU: 9ms

Nov 14 13:32:58 test-vm systemd[1]: Started test.service.
Nov 14 13:32:58 test-vm test-start[545]: test
Nov 14 13:32:58 test-vm systemd[1]: test.service: Deactivated successfully.
```
