From: "sghng" <sghng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] typ2docx: init at 0.8.0; python3Packages.{saxonche, pdfservices-sdk}: init
Date: Wed, 10 Dec 2025 06:28:16 +0000
Message-ID: <467150.c3635592135@nixpkgs.nixlore.dev>
In-Reply-To: <467150@nixpkgs.nixlore.dev>
References: <467150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467150#issuecomment-3635592135
X-GitHub-Login: sghng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > If you're referring to the recent post in NixOS forum, it was installed via uv, so it's irrelevant I guess?
> 
> 
> 
> Yes, I'm suggesting him to use this pr, because saxonche can't work without patchelf, which means it has to be packaged in nixpkgs.
> 
>  
> 
> > The problem with the patch is, it functions the same, but users won't see that flag in the help doc.
> 
> 
> 
> Are the flags expected, or it misses something?
> 
> 
> 
> ```
> 
> tb% ./result/bin/typ2docx --help                                  
> 
>                                                                                                                                                     
> 
>  Usage: typ2docx [OPTIONS] INPUT [-- TYPST_OPT...]                                                                                                  
> 
>                                                                                                                                                     
> 
>  Convert a Typst project to DOCX format.                                                                                                            
> 
>                                                                                                                                                     
> 
> ╭─ Arguments ──────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────╮
> 
> │ *    input           PATH               Entry point to the Typst project [required]                                                              │
> 
> │      typst_opts      [-- TYPST_OPT...]  Options forwarded to the Typst compiler (must follow --).                                                │
> 
> ╰──────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────╯
> 
> ╭─ Options ────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────╮
> 
> │ *  --engine              -e      [acrobat|pdfservices|pdf2docx]  The engine used to convert PDF to DOCX. [required]                              │
> 
> │    --output              -o      PATH                            Output DOCX file path. [default: (input.with_suffix('.docx'))]                  │
> 
> │    --debug               -d                                      Keep intermediate files in working directory for inspection.                    │
> 
> │    --install-acrobat                                             Install trusted functions for Adobe Acrobat.                                    │
> 
> │    --install-completion                                          Install completion for the current shell.                                       │
> 
> │    --show-completion                                             Show completion for the current shell, to copy it or customize the              │
> 
> │                                                                  installation.                                                                   │
> 
> │    --help                                                        Show this message and exit.                                                     │
> 
> ╰──────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────╯
> 
> ```

Never mind, it should be the same. I thought changing `[]` to `None` will change the arg type hint but seems like it looks the same.
