From: "bokicoder" <bokicoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wrappers: migrate to use overlayfs
Date: Sun, 06 Dec 2026 13:29:43 +0000
Message-ID: <570566.c7458208221@nixpkgs.nixlore.dev>
In-Reply-To: <570566@nixpkgs.nixlore.dev>
References: <570566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570566#issuecomment-7458208221
X-GitHub-Login: bokicoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inspired by the etc module, this approach works too.
```
{
  systemd.mounts = [
    {
      where = "/run/aaa/meta";
      what =
        let
          dump = pkgs.writeText "dump" ''
            / 4096 40755 1 0 0 0 0.0 - - -
            /intel_gpu_top 1 100511 1 0 0 0 1.0 ${
              lib.removePrefix (builtins.storeDir + "/") pkgs.intel-gpu-tools
            }/bin/intel_gpu_top - - security.capability=\x01\x00\x00\x02\x00\x01\x00\x00\x00\x00\x00\x00\x40\x00\x00\x00\x00\x00\x00\x00
          '';
        in
        toString (
          pkgs.runCommandLocal "wrappers.erofs"
            {
              nativeBuildInputs = with pkgs.buildPackages; [
                composefs
                erofs-utils
              ];
            }
            ''
              mkcomposefs --from-file ${dump} $out
              fsck.erofs $out
            ''
        );
      type = "erofs";
      wantedBy = [ "local-fs.target" ];
      before = [ "local-fs.target" ];
    }
    {
      where = "/run/aaa/bin";
      what = "overlay";
      type = "overlay";
      options = lib.concatStringsSep "," ([
        "ro"
        "relatime"
        "redirect_dir=on"
        "metacopy=on"
        "lowerdir=/run/aaa/meta::${builtins.storeDir}"
      ]);
      wantedBy = [ "local-fs.target" ];
      before = [ "local-fs.target" ];
      unitConfig.RequiresMountsFor = [
        "/run/aaa/meta"
      ];
    }
  ];
}
```
