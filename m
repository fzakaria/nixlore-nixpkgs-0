From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntlm_theft: init at 0-unstable-2026-09-09
Date: Fri, 15 May 2026 22:10:22 +0000
Message-ID: <506133.rc3251258857@nixpkgs.nixlore.dev>
In-Reply-To: <506133.r4301679751@nixpkgs.nixlore.dev>
References: <506133@nixpkgs.nixlore.dev> <506133.r4301679751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506133#discussion_r3251258857
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nt/ntlm-theft/package.nix b/pkgs/by-name/nt/ntlm-theft/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  propagatedBuildInputs = with python3.pkgs; [
> +    xlsxwriter
> +  ];
> +
> +  prePatch = ''
> +    # Fix broken shebang
> +    substituteInPlace ntlm_theft.py \
> +      --replace "#!/usr/bin/env " "#!/usr/bin/env python3"

```suggestion
      --replace-fail "#!/usr/bin/env " "#!/usr/bin/env python3"
```
