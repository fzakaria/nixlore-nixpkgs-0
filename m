From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] earlyoom: 1.8.2 -> 1.9.0
Date: Fri, 30 Jan 2026 17:36:03 +0000
Message-ID: <483412.rc2747299770@nixpkgs.nixlore.dev>
In-Reply-To: <483412.patch.7c08304f8ed8@nixpkgs.nixlore.dev>
References: <483412@nixpkgs.nixlore.dev> <483412.patch.7c08304f8ed8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483412#discussion_r2747299770
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ea/earlyoom/package.nix b/pkgs/by-name/ea/earlyoom/package.nix
> @@ -13,33 +12,28 @@
> [...]
> -    hash = "sha256-HZ7llMNdx2u1a6loIFjXt5QNkYpJp8GqLKxDf9exuzE=";
> +    hash = "sha256-eNWg96+uQn/s+iBCm8TH26pXVVzBdqbeQxVP2t4W7YA=";
>    };
>  
>    outputs = [ "out" ] ++ lib.optionals withManpage [ "man" ];
>  
> -  patches = [
> -    ./0000-fix-dbus-path.patch

> The patch in 000-fix-dbus-path.patch was fixed [here](https://github.com/rfjakob/earlyoom/commit/4fb4ab89a495427305c82983d168a0efb3482921)

I think it's still needed, can you explain how was it fixed? The patch was needed because on NixOS `/usr/bin` doesn't contain anything (other than `env`). In the commit you linked looks like this code snippet was [only moved](https://github.com/rfjakob/earlyoom/commit/4fb4ab89a495427305c82983d168a0efb3482921#diff-0bc65e62b22f542a4d4a54ff38bc3238ec54565b476faceec08b5db98e8cc590R123).
