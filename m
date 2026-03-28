From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tink-tinkey: init at 1.14.1
Date: Sat, 28 Mar 2026 22:36:38 +0000
Message-ID: <502320.rc3005414097@nixpkgs.nixlore.dev>
In-Reply-To: <502320.patch.09ed0ff73ac6@nixpkgs.nixlore.dev>
References: <502320@nixpkgs.nixlore.dev> <502320.patch.09ed0ff73ac6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502320#discussion_r3005414097
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tink-tinkey/package.nix b/pkgs/by-name/ti/tink-tinkey/package.nix
> @@ -0,0 +1,121 @@
> [...]
> +  };
> +in
> +buildBazelPackage rec {
> +  pname = "tink-tinkey";
> +  version = "1.13.0";
> +
> +  env = {
> +    JAVA_HOME = jdk_headless.home;

```suggestion
    JAVA_HOME = jre.home;
```

I'm pretty sure this would also work so you can remove `jdk_headless` completely.  Let me know if I'm wrong.
