From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beamPackages.buildMix: compile non-deterministic deps in $out/src
Date: Sat, 18 Jul 2026 20:33:25 +0000
Message-ID: <506184.c5012823503@nixpkgs.nixlore.dev>
In-Reply-To: <506184@nixpkgs.nixlore.dev>
References: <506184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506184#issuecomment-5012823503
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> surface writes to config?!? could they, not? that seems like a bad practice that we're enabling instead of pushing back on.

I don't know but the way Bonfire (not in Nixpkgs, yet) uses it,
`surface_form_helpers` tries to remove and generate `.hooks.js` files in `appConfigPath`:
```console
$ nix -L build -f. bonfire.ember.mixNixDeps.surface_form_helpers
[…]
erlang27.3.4.7-surface_form_helpers> Generated surface_form_helpers app
erlang27.3.4.7-surface_form_helpers> <- Ran mix compile.app in 4ms
erlang27.3.4.7-surface_form_helpers> -> Running mix compile.surface --no-deps-check (inside Surface.Form.MixProject)
erlang27.3.4.7-surface_form_helpers> ** (File.Error) could not remove file "/nix/store/7ya12s6c62v1kq3bv18skii86lwrcg6w-erlang27.3.4.7-surface_form_helpers-0.2.0/src/config/current_flavour/assets/hooks/Bonfire.Editor.Milkdown.hooks.js": permission denied
erlang27.3.4.7-surface_form_helpers>     (elixir 1.18.4) lib/file.ex:1222: File.rm!/1
erlang27.3.4.7-surface_form_helpers>     (elixir 1.18.4) lib/enum.ex:987: Enum."-each/2-lists^foreach/1-0-"/2
erlang27.3.4.7-surface_form_helpers>     (surface 0.12.3) lib/mix/tasks/compile/surface.asset_generator.ex:312: Mix.Tasks.Compile.Surface.AssetGenerator.delete_unused_hooks_files!/2
erlang27.3.4.7-surface_form_helpers>     (surface 0.12.3) lib/mix/tasks/compile/surface.asset_generator.ex:191: Mix.Tasks.Compile.Surface.AssetGenerator.generate_js_files/2
erlang27.3.4.7-surface_form_helpers>     (surface 0.12.3) lib/mix/tasks/compile/surface.asset_generator.ex:35: Mix.Tasks.Compile.Surface.AssetGenerator.do_run/2
erlang27.3.4.7-surface_form_helpers>     (surface 0.12.3) lib/mix/tasks/compile/surface.ex:198: Mix.Tasks.Compile.Surface.do_run/1
erlang27.3.4.7-surface_form_helpers>     (mix 1.18.4) lib/mix/task.ex:495: anonymous fn/3 in Mix.Task.run_task/5
erlang27.3.4.7-surface_form_helpers>     (stdlib 6.2.2.2) timer.erl:595: :timer.tc/2
```
I can gate that behind a `appConfigPathWritable` if you prefer?
