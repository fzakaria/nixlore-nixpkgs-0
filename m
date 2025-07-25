From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruff: 0.12.4 -> 0.12.5
Date: Fri, 25 Jul 2025 12:52:40 +0000
Message-ID: <428276.c3117690711@nixpkgs.nixlore.dev>
In-Reply-To: <428276@nixpkgs.nixlore.dev>
References: <428276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428276#issuecomment-3117690711
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running this with `preCheck = "export NO_COLOR=1"` leads to a lengthy error in a subcrate. I seem to remember this error popping up before @GaetanLepage, how did we resolve it that time?

NO_COLOR=1 For the inclined reviewer
```console
ruff> failures:
ruff>     expected_type
ruff>     footer
ruff>     format
ruff>     multislice
ruff> 
ruff> test result: FAILED. 0 passed; 4 failed; 0 ignored; 0 measured; 0 filtered out; finished in 17.47s
ruff> 
ruff> error: test failed, to rerun pass `-p ruff_annotate_snippets --test examples`
error: builder for '/nix/store/yz4g7fm2zz9n4sad9b723d3xnrvfrmj4-ruff-0.12.5.drv' failed with exit code 101;
       last 25 log lines:
       >   33      -     <tspan x="10px" y="118px"><tspan>   </tspan><tspan class="fg-bright-blue bold">|</tspan>
       >        29 +     <tspan x="10px" y="118px"><tspan>   |</tspan>
       >   34   30 | </tspan>
       >   35      -     <tspan x="10px" y="136px"><tspan>   </tspan><tspan class="fg-bright-blue bold">= </tspan><tspan class="fg-bright-green bold">note</tspan><tspan>: expected type: `snippet::Annotation`</tspan>
       >        31 +     <tspan x="10px" y="136px"><tspan>   = note: expected type: `snippet::Annotation`</tspan>
       >   36   32 | </tspan>
       >   37   33 |     <tspan x="10px" y="154px"><tspan>              found type: `__&amp;__snippet::Annotation`</tspan>
       >   38   34 | </tspan>
       >   39   35 |     <tspan x="10px" y="172px">
       >   40   36 | </tspan>
       >   41   37 |   </text>
       > 
       > Update with SNAPSHOTS=overwrite
       >
       >
       >
       > failures:
       >     expected_type
       >     footer
       >     format
       >     multislice
       >
       > test result: FAILED. 0 passed; 4 failed; 0 ignored; 0 measured; 0 filtered out; finished in 17.47s
       >
       > error: test failed, to rerun pass `-p ruff_annotate_snippets --test examples`
       For full logs, run 'nix log /nix/store/yz4g7fm2zz9n4sad9b723d3xnrvfrmj4-ruff-0.12.5.drv'.
┏━ 1 Errors: 
 ⋮ 
┃        > 
┃        > Update with SNAPSHOTS=overwrite
┃        >
┃        >
┃        >
┃        > failures:
┃        >     expected_type
┃        >     footer
┃        >     format
┃        >     multislice
┃        >
┃        > test result: FAILED. 0 passed; 4 failed; 0 ignored; 0 measured; 0 filtered out; finished in 17.47s
┃        >
┃        > error: test failed, to rerun pass `-p ruff_annotate_snippets --test examples`
┃        For full logs, run 'nix log /nix/store/yz4g7fm2zz9n4sad9b723d3xnrvfrmj4-ruff-0.12.5.drv'.
┣━ Dependency Graph:
┃ ⚠ ruff-0.12.5 failed with exit code 101 after ⏱ 12m7s in checkPhase
┣━━━                                                        
┗━ ∑ ⚠ Exited after 1 build failures at 14:48:44 after 12m9s
```
