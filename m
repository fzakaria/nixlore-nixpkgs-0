From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ceph: 19.2.3 -> 20.2.1
Date: Mon, 23 Mar 2026 19:33:10 +0000
Message-ID: <494583.rc2977148259@nixpkgs.nixlore.dev>
In-Reply-To: <494583.rc2972440161@nixpkgs.nixlore.dev>
References: <494583@nixpkgs.nixlore.dev> <494583.rc2972440161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494583#discussion_r2977148259
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/ceph/scope.nix b/pkgs/by-name/ce/ceph/scope.nix
> @@ -0,0 +1,27 @@
> +{ lib, pkgs }:
> +
> +lib.makeScope pkgs.newScope (self: {

This is just out of curiosity, I still think we should leave it with `makeScope`, but here's the diff between using `makeScope` and `makeScopeWithSplicing'` when cross-compiling ceph from `x86_64-linux` to `aarch64-linux`.

```diff
- result-no-splicing.drv:{out}
+ result-with-splicing.drv:{out}
• The set of input derivation names do not match:
    + python3-3.12.13-env
• The environments do not match:
    nativeBuildInputs=''
    /nix/store/pr78hqjm9fk9pw7wiyyjcwzf8ggs1ip7-autoconf-2.72
/nix/store/ppswsvz4c4jxiq0rj07ahkx3znmdqbzb-automake-1.18.1 
/nix/store/q800b7nrqa8csf2gcds2i83w1icsda5w-cmake-4.1.2 
/nix/store/l2y7kzzcjxcjwvm5nxmy8r3mpxjvm3jp-fmt-12.1.0-dev 
/nix/store/7yvcckar1lzhqnr0xx2n19nsdjd4qa4d-git-2.53.0 
/nix/store/v1hr0hwgz2hiy12r3rqnkv5x7bsr4ddw-make-shell-wrapper-hook 
/nix/store/z87qgp40llfyjq778xhjwimqynhgyhdh-libtool-2.5.4 
/nix/store/fmi4hc72q7yd6jcdyfa2sd0ilbmx30wq-nasm-3.01 
/nix/store/cr67lgy4v5645v4385lj7iasfr8y84ya-aarch64-unknown-linux-gnu-pkg-config-wrapper-0.29.2
-/nix/store/wy74x1d7rafj4bnhy2bbmpypyr1nvj2a-python3-aarch64-unknown-linux-gnu-3.12.13-env
+/nix/store/m1rhqg8pp5vh99fb8pfr3m5g8597rvy3-python3-3.12.13-env 
/nix/store/vpa4absj5wnj4fkb9phd9qnh8wbdr7dl-python3-aarch64-unknown-linux-gnu-3.12.13
/nix/store/cxjrgambrh9hvvwzbqi37vybm7rccgdk-wrap-python-hook 
/nix/store/qnnigprif5vrj9c0bkpj6w0nd46fm3mm-which-2.23 
/nix/store/vkdaamw400ard8h0q1560kxigdkkhgn6-ensure-newer-sources-hook 
/nix/store/xmkhgkxf9n54pf3w901415x57gbfz1pp-doxygen-1.16.1 
/nix/store/c3lchpxlwk89fd6qshz74hgzd8g5cc4h-graphviz-12.2.1 
/nix/store/jg9q9lynm3j2jaihq1930v1nn08mcddc-lttng-ust-2.14.0-dev 
/nix/store/925mknmy51jhqm4r0qjj2lh9b2dbha4x-gperf-3.3
''
```

The difference is only in the Python environment used in `nativeBuildInputs`. Without splicing, it uses a splice that runs on `aarch64-linux`, which is incorrect, since `nativeBuildInputs` should have as build, host, and target platforms the `x86_64-linux` platform. Using splicing fixes that issue.
