From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchNextcloudApp: add sha512
Date: Sat, 23 Aug 2025 01:15:01 +0000
Message-ID: <435930.rc2294996900@nixpkgs.nixlore.dev>
In-Reply-To: <435930.patch.49548431d7d7@nixpkgs.nixlore.dev>
References: <435930@nixpkgs.nixlore.dev> <435930.patch.49548431d7d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435930#discussion_r2294996900
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchnextcloudapp/default.nix b/pkgs/build-support/fetchnextcloudapp/default.nix
> @@ -19,31 +20,47 @@
> [...]
> +        else
> +          { };
> +    in
> +    {
> +      inherit url;
> +    }
> +    // hashAttrs
> +    // {

```suggestion
  src = (if unpack then fetchzip else fetchurl) {
    inherit url hash sha256 sha512;
```
