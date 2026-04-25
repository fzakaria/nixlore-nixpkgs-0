From: "N4CH723HR3R" <N4CH723HR3R@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] emissary: include necessary dynamic library guis, and 0.3.1 -> 0.4.0
Date: Sat, 25 Apr 2026 20:18:40 +0000
Message-ID: <510027.c4320474936@nixpkgs.nixlore.dev>
In-Reply-To: <510027@nixpkgs.nixlore.dev>
References: <510027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510027#issuecomment-4320474936
X-GitHub-Login: N4CH723HR3R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also while I was at it @N4CH723HR3R I went ahead and dug around with the webUI and found you need to explicitly enable a cargo feature, during the build step to get the web-ui to have any functionality at all, ie by adding something like:
>
> ```nix
> cargoHash = "sha256-cP1ddtppcSUhl2G2C/Pd4+C/xqlB27/D12t5lFUfChQ=";
> cargoBuildFlags = [ "--features" "web-ui" ];
> # ^^^^^Add this Line ^^^^^^^
> nativeBuildInputs = [
>   pkg-config
> ]
> ```
>
> However, its impossible to build the package with both the "web-ui" and the "native" features enabled at the same time:
>
> ```
>    Compiling clap v4.5.40
>    Compiling yosemite v0.7.0
>    Compiling emissary-util v0.4.0 (/build/source/emissary-util)
>    Compiling emissary-cli v0.4.0 (/build/source/emissary-cli)
> error[E0428]: the name `main` is defined multiple times
>    --> emissary-cli/src/main.rs:472:1
>     |
> 403 | fn main() -> anyhow::Result<()> {
>     | ------------------------------- previous definition of the value `main` here
> ...
> 472 | fn main() -> anyhow::Result<()> {
>     | ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ `main` redefined here
>     |
>     = note: `main` must be defined only once in the value namespace of this module
> 
> error: native and web ui cannot be enabled at the same time
>   --> emissary-cli/src/main.rs:59:1
>    |
> 59 | compile_error!("native and web ui cannot be enabled at the same time");
>    | ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
> ```
>
> There are a couple ways we could solve this on our end, maybe by building the 2 versions in a single derivation and shipping them both, or by including 2 deriviations. Although the cleanest solution might just be to submit a PR to emissary to allow switching between both at runtime, since I am sure its going to be annoying for packaging with other distros.

you can also do
```nix
buildFeatures = [ "a" "b" "c" ];
```
