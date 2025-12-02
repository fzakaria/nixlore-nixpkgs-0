From: "SkamDart" <SkamDart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] faiss: optional builds for C API and shared libraries
Date: Tue, 02 Dec 2025 17:46:18 +0000
Message-ID: <466688.rc2582227161@nixpkgs.nixlore.dev>
In-Reply-To: <466688.rc2577162390@nixpkgs.nixlore.dev>
References: <466688@nixpkgs.nixlore.dev> <466688.rc2577162390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466688#discussion_r2582227161
X-GitHub-Login: SkamDart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/faiss/package.nix b/pkgs/by-name/fa/faiss/package.nix
> @@ -3,11 +3,13 @@
>    config,
>    fetchFromGitHub,
>    stdenv,
> +  capiSupport ? false,

I assume by cost much you mean much does this increase closure size and compilation time but let me know if you're like me to measure something else.

```bash
$ time nix build --expr '(import ./default.nix {}).faiss' --print-out-paths --impure --rebuild
/nix/store/vdcddny4kz35iz2d05d6lpw3mg8qc60v-faiss-1.13.0

________________________________________________________
Executed in  185.60 secs      fish           external
   usr time  342.40 millis  637.00 micros  341.77 millis
   sys time  121.33 millis  481.00 micros  120.85 millis
 
$ nix path-info -Sh /nix/store/vdcddny4kz35iz2d05d6lpw3mg8qc60v-faiss-1.13.0
/nix/store/vdcddny4kz35iz2d05d6lpw3mg8qc60v-faiss-1.13.0         159.0 MiB
```

vs 
```bash
$ time nix build --expr '(import ./default.nix {}).faiss.override { capiSupport = true; }' --impure --print-out-paths --rebuild
/nix/store/jsrfgz4h8gy5k5rwma1m6dzvmk06q2gn-faiss-1.13.0

________________________________________________________
Executed in  180.49 secs      fish           external
   usr time  347.84 millis    1.20 millis  346.64 millis
   sys time   94.52 millis    0.09 millis   94.44 millis

$ nix path-info -Sh /nix/store/jsrfgz4h8gy5k5rwma1m6dzvmk06q2gn-faiss-1.13.0
/nix/store/jsrfgz4h8gy5k5rwma1m6dzvmk06q2gn-faiss-1.13.0         159.7 MiB
```

Build times are negligible and the difference is likely attributed to my changing system load, caching, etc... Happy to be more rigorous about this if you'd prefer.

Increase in closure size is also trivial.
