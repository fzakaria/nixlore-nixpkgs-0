From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libredirect: add more functions and fixes
Date: Sat, 24 Jan 2026 12:00:21 +0000
Message-ID: <483171.rc2724079612@nixpkgs.nixlore.dev>
In-Reply-To: <483171.patch.6656986570b3@nixpkgs.nixlore.dev>
References: <483171@nixpkgs.nixlore.dev> <483171.patch.6656986570b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483171#discussion_r2724079612
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libredirect/libredirect.c b/pkgs/by-name/li/libredirect/libredirect.c
> @@ -383,6 +383,26 @@ WRAPPER(DIR *, opendir)(const char * path)
>  }
>  WRAPPER_DEF(opendir)
>  
> +#if !defined(__APPLE__)
> +WRAPPER(ssize_t, getxattr)(const char * path, const char * name, void * value, size_t size)
> +{
> +    int (*getxattr_real) (const char *, const char *, void *, size_t) = LOOKUP_REAL(getxattr);

Still not sure why it's ok for this variable's return type to be `int` when the ultimate return type is `ssize_t`, but it doesn't look like you're the first to do it here :shrug:
