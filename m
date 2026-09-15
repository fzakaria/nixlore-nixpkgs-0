From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/printers: collect provisioning into CUPS' `ExecStartPost`
Date: Tue, 15 Sep 2026 07:26:14 +0000
Message-ID: <558981.rc4013072324@nixpkgs.nixlore.dev>
In-Reply-To: <558981.rc4012547151@nixpkgs.nixlore.dev>
References: <558981@nixpkgs.nixlore.dev> <558981.rc4012547151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558981#discussion_r4013072324
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/printers.nix b/nixos/modules/hardware/printers.nix
> @@ -360,84 +278,141 @@ in
> [...]
> -              (attrMap enableClass)
> -              concatLines
> -            ];
> -          in
> -          ''
> -            #### CLASS DEFINITIONS ####
> -            ${classDefs}
> +            getPrinters =

Yeah, I'm aware. But keeping them at the top made it a pain to work with as well, always having to scroll up and down to remind myself of the definitions. Would it be easier to review if I moved the moving into a different commit?
