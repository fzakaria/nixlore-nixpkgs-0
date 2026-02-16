From: "britter" <britter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: minio: package abandoned by upstream
Date: Mon, 16 Feb 2026 10:53:50 +0000
Message-ID: <490996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490996
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream repository has been archived on 2026-02-13 and will no longer be maintained: https://github.com/minio/minio. The plan is to cut dependencies now, mark it insecure after and ideally not ship it in 26.05.

## TODOs

Reduce downstream package consumers:
* [x] Skip S3 tests in `arrow-cpp` `pkgs/by-name/ar/arrow-cpp/package.nix` @tobim, @veprbl, @cpcloud #492170
* [x] https://github.com/NixOS/nixpkgs/pull/494583

NixOS Tests to update:

* [x] `nixos/tests/atticd.nix` @zhaofengli, @aciceri, @Defelo #492528
* [x] `nixos/tests/clickhouse/s3.nix` @jpds https://github.com/NixOS/nixpkgs/pull/509505
* [x] `nixos/tests/ente/default.nix` @oddlama https://github.com/NixOS/nixpkgs/pull/509708
* [x] `nixos/tests/nextcloud/with-objectstore.nix` @onny, @Ma27, @provokateurin (https://github.com/NixOS/nixpkgs/pull/492794)
* [x] `nixos/tests/thanos.nix` @jpds https://github.com/NixOS/nixpkgs/pull/509503
* [x] `nixos/tests/web-apps/lasuite-docs.nix` @soyouzpanda  #509251 

NixOS modules depending on minIO:

* [x] `nixos/modules/services/development/athens.nix` cc @katexochen @malt3 - https://github.com/NixOS/nixpkgs/pull/493931
* [ ] `nixos/modules/services/misc/gitea.nix` cc @techknowlogick @SuperSandro2000 - In option name only (but that matches upstream)
* [x] `nixos/modules/services/web-apps/ente.md` (documentation update) cc @oddlama @pinpox @nicegamer7 https://github.com/NixOS/nixpkgs/pull/509708
* [x] `nixos/modules/services/web-apps/hedgedoc.nix` (documentation update) cc @SuperSandro2000 https://github.com/NixOS/nixpkgs/pull/509424
* [x] `nixos/modules/services/web-apps/outline.nix` (documentation update) cc @e1mo @xanderio @cab404 @yrd https://github.com/NixOS/nixpkgs/pull/494633
* [x] `nixos/modules/virtualisation/incus.nix` cc @NixOS/lxc upstream issue https://github.com/lxc/incus/issues/2956 (scheduled for 7.0), PR to remove minio https://github.com/NixOS/nixpkgs/pull/515853


Other tasks:

* [x] Tag `minio` as insecure https://github.com/NixOS/nixpkgs/pull/491337
* [x] Add section to 26.05 release notes https://github.com/NixOS/nixpkgs/pull/516173
* [ ] Update references in https://wiki.nixos.org
  * [ ] https://wiki.nixos.org/wiki/Nextcloud#Object_store @onny, @Ma27, @provokateurin
* Investigate what to do with `minio-client`
  * #594622

Later:

* [ ] Remove `minio` package and NixOS module #572974

---
GitHub: https://github.com/NixOS/nixpkgs/issues/490996
