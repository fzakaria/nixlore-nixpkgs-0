From: "puzzlewolf" <puzzlewolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.html2pdf4doc: 0.0.21 -> 0.0.25
Date: Fri, 19 Dec 2025 09:55:10 +0000
Message-ID: <471689.c3674360038@nixpkgs.nixlore.dev>
In-Reply-To: <471689@nixpkgs.nixlore.dev>
References: <471689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471689#issuecomment-3674360038
X-GitHub-Login: puzzlewolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @LucienDufour, thanks for updating the package and talking to upstream :)

This builds fine, here's the result I got from nixpkgs-review:
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 471689`
Commit: `ccd728cab6b30cfd76d123d085a0b0cbd68094a7`

---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- nixpkgs-manual
- python312Packages.html2pdf4doc
- python312Packages.html2pdf4doc.dist
- python313Packages.html2pdf4doc
- python313Packages.html2pdf4doc.dist
- strictdoc
- strictdoc.dist

That looks goot, but `strictdoc` doesn't run:
```
$ ./results/strictdoc-x86_64-linux/bin/strictdoc
Traceback (most recent call last):
  File "/nix/store/9m20mq3z4ign14aifll176sz944mjflq-strictdoc-0.10.1/bin/.strictdoc-wrapped", line 6, in <module>
    from strictdoc.cli.main import main
  File "/nix/store/9m20mq3z4ign14aifll176sz944mjflq-strictdoc-0.10.1/lib/python3.13/site-packages/strictdoc/cli/main.py", line 30, in <module>
    from strictdoc.commands.diff_command import DiffCommand
  File "/nix/store/9m20mq3z4ign14aifll176sz944mjflq-strictdoc-0.10.1/lib/python3.13/site-packages/strictdoc/commands/diff_command.py", line 10, in <module>
    from strictdoc.export.html.html_generator import HTMLGenerator
  File "/nix/store/9m20mq3z4ign14aifll176sz944mjflq-strictdoc-0.10.1/lib/python3.13/site-packages/strictdoc/export/html/html_generator.py", line 9, in <module>
    from html2pdf4doc.html2pdf4doc import PATH_TO_HTML2PDF4DOC_JS
ModuleNotFoundError: No module named 'html2pdf4doc.html2pdf4doc'
```
I think that means `strictdoc` should be updated, too, it's still at `0.10.1` from July 2025, while the newest release is `0.15.3` from yesterday. Do you feel like looking into that, too? Or should I give it a go?
