From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst-plugins-rs: 0.14.4 -> 0.15.3
Date: Sun, 19 Jul 2026 22:33:31 +0000
Message-ID: <534714.c5017627132@nixpkgs.nixlore.dev>
In-Reply-To: <534714@nixpkgs.nixlore.dev>
References: <534714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534714#issuecomment-5017627132
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah upstreaming them would be good, but i mostly just wanted to cobble together something to make it *work*, not necessarily to do it the "proper" way. The awful meson flags override with the grep doesn't sit quite right with me, because that overrides existing meson flags. I'd very much *like* to not have to disable any tests and drop that whole nonsense. But short of that, i want the test failures to be well-understood at least.

As to the fixes:
- (upstream) code blocks need to have a language attached. If no language notice is attached, they will be interpreted as rust and compiled (which fails)
- (upstream) indents (such as in bullet point) must have less than 4 leading spaces or else that too will be interpreted as a code block (not quite sure if there is a better way to make that work than just removing some of the leading spaces)
- `GST_PLUGIN_PATH` can be used to tell it where to find plugins, and some tests need the plugins built during `buildPhase`. However, tests run before install, so `GST_PLUGIN_PATH` can be used to make the rust build directory discoverable as a plugin source.
- `CARGO_BUILD_JOBS` should already default correctly
- it makes sense to `patchShebangs cargo_wrapper.py dependencies.py` both in one place (`postPatch` probably)
- while debugging, i saw it complain about the plugin scanner. `GST_PLUGIN_SCANNER` fixed that, but i am not actually sure whether that is needed still.
