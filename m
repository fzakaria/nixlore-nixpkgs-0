From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autopush-rs: init at 1.81.3
Date: Tue, 19 May 2026 21:16:20 +0000
Message-ID: <520214.rc3269681342@nixpkgs.nixlore.dev>
In-Reply-To: <520214.rc3269426765@nixpkgs.nixlore.dev>
References: <520214@nixpkgs.nixlore.dev> <520214.rc3269426765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520214#discussion_r3269681342
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autopush-rs/package.nix b/pkgs/by-name/au/autopush-rs/package.nix
> @@ -0,0 +1,126 @@
> [...]
> +
> +  env = {
> +    #needed for bingen to find libc
> +    BINDGEN_EXTRA_CLANG_ARGS = "-I${stdenv.cc.libc.dev}/include";
> +    CMAKE_POLICY_VERSION_MINIMUM = "3.5";
> +  };
> +
> +  #check build fails

```
       >
       > error[E0277]: the trait bound `AppState: Default` is not satisfied
       >    --> autoconnect/autoconnect-ws/autoconnect-ws-sm/src/unidentified.rs:295:15
       >     |
       > 295 |             ..Default::default()
       >     |               ^^^^^^^^^^^^^^^^^^ the trait `Default` is not implemented for `AppState`
```
i am not even sure if the unit tests are still maintained by upstream or if they fully rely on their docker stack for end to end testing
