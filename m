From: "DeepslateQAQ" <DeepslateQAQ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: lutris-free
Date: Sat, 02 May 2026 16:24:21 +0000
Message-ID: <513245.c4364235439@nixpkgs.nixlore.dev>
In-Reply-To: <513245@nixpkgs.nixlore.dev>
References: <513245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513245#issuecomment-4364235439
X-GitHub-Login: DeepslateQAQ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Confirming the openldap test workaround from [@cmspam](https://github.com/cmspam) fixes the lutris build for me. Applied as a flake overlay:
> 
> (final: prev: {
>   openldap = prev.openldap.overrideAttrs (_: {
>     doCheck = false;
>   });
> })

Not suggested as this overrides openldap on all platforms. Only i686 is affected. A comment above gave a cleaner workaround: `doCheck = !prev.stdenv.hostPlatform.isi686;`.
