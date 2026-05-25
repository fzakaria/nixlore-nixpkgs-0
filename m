From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.opentelemetry-{api, instrumentation}: bump
Date: Mon, 25 May 2026 00:06:58 +0000
Message-ID: <498050.rc3295557068@nixpkgs.nixlore.dev>
In-Reply-To: <498050.patch.a84547aa7489@nixpkgs.nixlore.dev>
References: <498050@nixpkgs.nixlore.dev> <498050.patch.a84547aa7489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498050#discussion_r3295557068
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/opentelemetry-instrumentation-requests/default.nix b/pkgs/development/python-modules/opentelemetry-instrumentation-requests/default.nix
> @@ -34,6 +34,8 @@ buildPythonPackage {
>      pytestCheckHook
>    ];
>  
> +  doCheck = false;

```suggestion
	# All tests hardcode requests version, and since requests package in nixpkgs is newer than expected by the package - all of the tests fail.
	# This should be fixed upstream, I do not see a good way to patch that at nixpkgs side.
  doCheck = false;
```
