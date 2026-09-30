From: "deadbaed" <deadbaed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] opencloud: introduce opencloud-production package
Date: Wed, 30 Sep 2026 20:54:32 +0000
Message-ID: <555011.c5919556025@nixpkgs.nixlore.dev>
In-Reply-To: <555011@nixpkgs.nixlore.dev>
References: <555011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555011#issuecomment-5919556025
X-GitHub-Login: deadbaed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To test the update to the module, I created a small VM with this configuration (the opencloud config comes from the nixos test):
```nix
{ config, lib, pkgs, ... }:

let
  port = 9200;
  certs = import <nixpkgs/nixos/tests/common/acme/server/snakeoil-certs.nix>;
  inherit (certs) domain;
in
{
  imports = [ <nixpkgs/nixos/modules/virtualisation/qemu-vm.nix> ];

  virtualisation.qemu.networkingOptions = lib.mkForce [
    "-device e1000,netdev=net0"
    "-netdev user,id=net0,hostfwd=tcp:0.0.0.0:${builtins.toString port}-:${builtins.toString port},\${QEMU_NET_OPTS:+,$QEMU_NET_OPTS}"
  ];

  networking.firewall.enable = false;
  networking.hosts."127.0.0.1" = [ domain ];
  security.pki.certificateFiles = [ certs.ca.cert ];

  services.opencloud = {
    inherit port;
    enable = true;
    # package = pkgs.opencloud;
    # package = pkgs.opencloud-production;
    address = "0.0.0.0";
    url = "https://${domain}:${builtins.toString port}";
    environment = {
      IDM_ADMIN_PASSWORD = "password";
      IDM_LDAPS_ADDR = "127.0.0.1:9235";
      IDM_LDAPS_CERT = "${certs.${domain}.cert}";
      IDM_LDAPS_KEY = "${certs.${domain}.key}";
      OC_INSECURE = "false";
      OC_LDAP_URI = "ldaps://${domain}:9235";
      OC_LDAP_CACERT = "${certs.${domain}.cert}";
      OC_HTTP_TLS_ENABLED = "true";
      OC_HTTP_TLS_CERTIFICATE = "${certs.${domain}.cert}";
      OC_HTTP_TLS_KEY = "${certs.${domain}.key}";
      PROXY_TLS = "true";
      PROXY_TRANSPORT_TLS_CERT = "${certs.${domain}.cert}";
      PROXY_TRANSPORT_TLS_KEY = "${certs.${domain}.key}";
      PROXY_INSECURE_BACKENDS = "true";
    };
  };
}
```
I used those commands to build and run the vm (and reusing the same hard drive while switching from a version to another):
```shell
nixos-rebuild build-vm -I nixos-config=./configuration.nix -I nixpkgs=/home/phil/src/nixpkgs/.worktree/opencloud-rolling-production |& nom

QEMU_KERNEL_PARAMS=console=ttyS0 ./result/bin/run-nixos-vm -nographic -cpu max
```
on my host I had to add this to my configuration.nix:
```nix
let
  certs = import <nixpkgs/nixos/tests/common/acme/server/snakeoil-certs.nix>;
  inherit (certs) domain;
in
{
  networking.hosts."127.0.0.1" = [ domain ];
}
```
Afterwards I was able to go to https://acme.test:9200/, sign in with `admin` / `password` and make sure everything worked. I did that for both versions, it works fine.
