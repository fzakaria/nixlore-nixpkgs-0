From: "schembriaiden" <schembriaiden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dms-shell: rename to dux-shell, 1.6.3 -> 2.0.0
Date: Wed, 21 Oct 2026 07:20:19 +0000
Message-ID: <576705.rc4334065580@nixpkgs.nixlore.dev>
In-Reply-To: <576705.rc4334046874@nixpkgs.nixlore.dev>
References: <576705@nixpkgs.nixlore.dev> <576705.rc4334046874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576705#discussion_r4334065580
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
> @@ -116,7 +116,7 @@
>  
>  - [hyprwhspr-rs](https://github.com/better-slop/hyprwhspr-rs), a keybind activated speech-to-text voice dictation utility built for use with Hyprland. Available as [services.hyprwhspr-rs](#opt-services.hyprwhspr-rs.enable).
>  
> -- [DankMaterialShell](https://danklinux.com), a complete desktop shell for Wayland compositors built with Quickshell. Available as [programs.dms-shell](#opt-programs.dms-shell.enable).
> +- [DankMaterialShell](https://danklinux.com), a complete desktop shell for Wayland compositors built with Quickshell. Available as [programs.dms-shell](#opt-programs.dux-shell.enable).

For some reason this [workflow](https://github.com/NixOS/nixpkgs/actions/runs/39559802708/job/119088199485?pr=576705) was erroring before saying:

```nix
copying path '/nix/store/8jdq9pwp81917ip4zkqy0r9pjg1akia6-nix-main-2.34.9' from 'https://cache.nixos.org'...
copying path '/nix/store/vkx0c8b9ybmq7fqxw756w5pfh36x6jbd-nix-expr-2.34.9' from 'https://cache.nixos.org'...
copying path '/nix/store/zpa052hc7nxk9ffhqzxr86yvba2apq2k-nix-flake-2.34.9' from 'https://cache.nixos.org'...
copying path '/nix/store/w9y360nawzhpw5wdf5rqqjgq5sgh128f-nix-cmd-2.34.9' from 'https://cache.nixos.org'...
copying path '/nix/store/r9gm02xn1kv1jphaar09rv4wv1h890v9-nix-2.34.9' from 'https://cache.nixos.org'...
copying path '/nix/store/dwzv4y0s7yigb9wfcpx0hss5kajss37d-nix-2.34.9' from 'https://cache.nixos.org'...
building '/nix/store/7ifb6q5czyw5xadpv5f68lyls5mv1v8d-lazy-options.json.drv'...
copying path '/nix/store/7m8qvrrbhvli4m23x9gkxwjy7v27wl35-python3.14-mdurl-0.1.2' from 'https://cache.nixos.org'...
copying path '/nix/store/adl8x0h8jd8d3z3yhmb4ixa2jxd42qlk-python3.14-markdown-it-py-4.2.0' from 'https://cache.nixos.org'...
copying path '/nix/store/xiypk78amldiapgfl33mdndkim8j5bh8-python3.14-mdit-py-plugins-0.6.1' from 'https://cache.nixos.org'...
copying path '/nix/store/vw25jq6q2q8mmzb97pal4fps9cfkcndi-nixos-render-docs-0.0' from 'https://cache.nixos.org'...
building '/nix/store/6ijpvj9dg00ajmivjdda7bq381wm512k-options.json.drv'...
building '/nix/store/3p5mcwh6ykipbcisr8aribspfis5vxi7-nixos-manual-html.drv'...
error: Cannot build '/nix/store/3p5mcwh6ykipbcisr8aribspfis5vxi7-nixos-manual-html.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/b5cjrd9fdivk2aijaahys65zknrqa3my-nixos-manual-html
       Last 25 log lines:
       >     manual.run_cli(args)
       >     ~~~~~~~~~~~~~~^^^^^^
       >   File "/nix/store/vw25jq6q2q8mmzb97pal4fps9cfkcndi-nixos-render-docs-0.0/lib/python3.14/site-packages/nixos_render_docs/manual.py", line 1084, in run_cli
       >     _run_cli_html(args)
       >     ~~~~~~~~~~~~~^^^^^^
       >   File "/nix/store/vw25jq6q2q8mmzb97pal4fps9cfkcndi-nixos-render-docs-0.0/lib/python3.14/site-packages/nixos_render_docs/manual.py", line 1076, in _run_cli_html
       >     md.convert(args.infile, args.outfile)
       >     ~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/vw25jq6q2q8mmzb97pal4fps9cfkcndi-nixos-render-docs-0.0/lib/python3.14/site-packages/nixos_render_docs/manual.py", line 702, in convert
       >     super().convert(infile, outfile)
       >     ~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^
       >   File "/nix/store/vw25jq6q2q8mmzb97pal4fps9cfkcndi-nixos-render-docs-0.0/lib/python3.14/site-packages/nixos_render_docs/manual.py", line 52, in convert
       >     raise RuntimeError(f"failed to render manual {infile}") from e
       > RuntimeError: failed to render manual manual.md
       > error:
       >     failed to render manual manual.md
       >
       > caused by:
       >    rendering release-notes/release-notes.md
       >
       > caused by:
       >     rendering release-notes/rl-2605.section.md
       >
       > caused by:
       > bad local reference, id #opt-programs.dms-shell.enable not known
       For full logs, run:
         nix log /nix/store/3p5mcwh6ykipbcisr8aribspfis5vxi7-nixos-manual-html.drv
nix-build-uncached: nix build failed: exit status 1

Error: Process completed with exit code 1.
```

Do you want me to remove that change and leave it erroring?
