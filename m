From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [Backport release-25.11] open-webui: 0.8.12 -> 0.9.5
Date: Sun, 17 May 2026 21:07:39 +0000
Message-ID: <520908.r4306296757@nixpkgs.nixlore.dev>
In-Reply-To: <520908@nixpkgs.nixlore.dev>
References: <520908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520908#pullrequestreview-4306296757
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The NixOS test was working before the upgrade, it looks like it needs some adjustments.

We are also seeing the issue on master.


```
open-webui> Rewriting #!/nix/store/sdfysgb89zdysrknjavcr0crs4qxpk8r-python3-3.13.12/bin/python3.13 to #!/nix/store/sdfysgb89zdysrknjavcr0crs4qxpk8r-python3-3.13.12
open-webui> wrapping `/nix/store/r1w9fj5gf4wnk462yxwh410a2rwxn1rw-open-webui-0.9.5/bin/open-webui'...
open-webui> Executing pythonRemoveTestsDir
open-webui> Finished executing pythonRemoveTestsDir
open-webui> Running phase: installCheckPhase
open-webui> no Makefile or custom installCheckPhase, doing nothing
open-webui> Running phase: pythonCatchConflictsPhase
open-webui> Found duplicated packages in closure for dependency 'datasets': 
open-webui>   datasets 3.6.0 (/nix/store/gc4qf65z1s9h8nd443qqmlj7a9mwjyim-python3.13-datasets-3.6.0)
open-webui>     dependency chain:
open-webui>       this derivation: /nix/store/r1w9fj5gf4wnk462yxwh410a2rwxn1rw-open-webui-0.9.5
open-webui>       ...depending on: /nix/store/gc4qf65z1s9h8nd443qqmlj7a9mwjyim-python3.13-datasets-3.6.0
open-webui>   datasets 4.0.0 (/nix/store/fh13sqqjnlbn6lfdjs6rvz3ajmid6xxb-python3.13-datasets-4.0.0)
open-webui>     dependency chain:
open-webui>       this derivation: /nix/store/r1w9fj5gf4wnk462yxwh410a2rwxn1rw-open-webui-0.9.5
open-webui>       ...depending on: /nix/store/591syggihvfagqasi8m62g0wpkhc7iqg-python3.13-colbert-ai-0.2.21
open-webui>       ...depending on: /nix/store/fh13sqqjnlbn6lfdjs6rvz3ajmid6xxb-python3.13-datasets-4.0.0
open-webui> 
open-webui> Package duplicates found in closure, see above. Usually this happens if two packages depend on different version of the same dependency.
```
