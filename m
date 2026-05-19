From: "linusg" <linusg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kiesel: init at 0.2.0
Date: Tue, 19 May 2026 08:16:06 +0000
Message-ID: <521655.rc3264701709@nixpkgs.nixlore.dev>
In-Reply-To: <521655.patch.98817ee929bd@nixpkgs.nixlore.dev>
References: <521655@nixpkgs.nixlore.dev> <521655.patch.98817ee929bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521655#discussion_r3264701709
X-GitHub-Login: linusg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kiesel/test.nix b/pkgs/by-name/ki/kiesel/test.nix
> @@ -0,0 +1,12 @@
> [...]
> +runCommand "kiesel-test-run"
> +  {
> +    nativeBuildInputs = [ kiesel ];
> +  }
> +  ''
> +    export NO_COLOR=1
> +    GOT=$(kiesel -p -c 'Array(16).join("wat" - 1) + "Batman!"')
> +    EXPECT='"NaNNaNNaNNaNNaNNaNNaNNaNNaNNaNNaNNaNNaNNaNNaNBatman!"'

nit:

```suggestion
    GOT=$(kiesel -p -c 'Array(16).join("wat" - 1) + " Batman!"')
    EXPECT='"NaNNaNNaNNaNNaNNaNNaNNaNNaNNaNNaNNaNNaNNaNNaN Batman!"'
```
