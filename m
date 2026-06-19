From: "lunagl" <lunagl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stalwart: 0.15.5 -> 0.16.10
Date: Fri, 19 Jun 2026 07:13:21 +0000
Message-ID: <531887.rc3440868591@nixpkgs.nixlore.dev>
In-Reply-To: <531887.patch.6e4955524a61@nixpkgs.nixlore.dev>
References: <531887@nixpkgs.nixlore.dev> <531887.patch.6e4955524a61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531887#discussion_r3440868591
X-GitHub-Login: lunagl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stalwart_0_16/package.nix b/pkgs/by-name/st/stalwart_0_16/package.nix
> @@ -0,0 +1,300 @@
> [...]
> +    "azure"
> +    "nats"
> +  ]
> +  ++ lib.optionals withFoundationdb [ "foundationdb" ]
> +  ++ lib.optionals stalwartEnterprise [ "enterprise" ];
> +
> +  doCheck = true;
> +  # doCheck = !(stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64);

If tests can run on aarch64-linux the commented out line should be removed, or otherwise reinstated. Any idea what the issue is/was here? I see that nixpkgs-review failed while compiling tests, but the error doesn't tell me much:
[454](https://github.com/debtquity/nixpkgs-review-gha/actions/runs/27795040784/job/82252860560#step:6:3456)
```
  stalwart>    Compiling proc_macros v0.16.9 (/build/source/crates/utils/proc-macros)
  stalwart> 
  stalwart> thread 'main' (19163) panicked at cargo-auditable/src/rustc_wrapper.rs:35:10:
  stalwart> rustc was terminated by a deadly signal
  stalwart> note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
  stalwart> error: could not compile `tests` (lib test)
```
