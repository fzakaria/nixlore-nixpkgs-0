From: "ZeroEcks" <ZeroEcks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.python-roborock: Incompatible with home-assistant 2026.2.x, requires 2026.3.x
Date: Mon, 16 Mar 2026 17:38:02 +0000
Message-ID: <500395.c4069455127@nixpkgs.nixlore.dev>
In-Reply-To: <500395@nixpkgs.nixlore.dev>
References: <500395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/500395#issuecomment-4069455127
X-GitHub-Login: ZeroEcks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I confirmed that the mypy checks would have caught this, so I don't think it's worth adding anything upstream. IMO the solution would be that we do some sort of (limited?) mypy check against home assistant components, which would reveal typing errors such as this.

Writing an upstream test would just pointlessly duplicate the work of the existing typings, which they do check upstream, but we (intentionally?) do not.

You can confirm this by adding

```nix
checkPhase = ''mypy homeassistant/components/${component}'';
```

and any other relevant dependencies into `home-assistant/tests.nix` then running `nix-build -A home-assistant.tests.components.roborock` with a downgraded and non-downgraded version of the package.

**Broken (non-downgraded)**
```
error: builder for '/nix/store/rqnnn52hbc5b8m3wwzi0g675ws7884c9-homeassistant-test-roborock-2026.2.3.drv' failed with exit code 1;
       last 30 log lines:
       > Finished executing pythonRemoveTestsDir
       > Running phase: installCheckPhase
       > homeassistant/components/http/static.py:27: error: Function is missing a type annotation for one or more arguments  [no-untyped-def]
       > homeassistant/components/matter/entity.py:274: error: Returning Any from function declared to return "str"  [no-any-return]
       > homeassistant/components/recorder/db_schema.py:195: error: Unused "type: ignore" comment  [unused-ignore]
       > homeassistant/components/recorder/db_schema.py:209: error: Unused "type: ignore" comment  [unused-ignore]
       > homeassistant/components/recorder/db_schema.py:214: error: Unused "type: ignore" comment  [unused-ignore]
       > homeassistant/components/stream/recorder.py:111: error: Unused "type: ignore" comment  [unused-ignore]
       > homeassistant/components/stream/recorder.py:134: error: Unused "type: ignore" comment  [unused-ignore]
       > homeassistant/components/stream/recorder.py:139: error: Unused "type: ignore" comment  [unused-ignore]
       > homeassistant/components/stream/recorder.py:146: error: Unused "type: ignore" comment  [unused-ignore]
       > homeassistant/components/stream/recorder.py:147: error: Unused "type: ignore" comment  [unused-ignore]
       > homeassistant/components/recorder/util.py:450: error: Unused "type: ignore" comment  [unused-ignore]
       > homeassistant/components/recorder/util.py:451: error: Unused "type: ignore" comment  [unused-ignore]
       > homeassistant/components/recorder/util.py:453: error: Unused "type: ignore" comment  [unused-ignore]
       > homeassistant/components/stream/worker.py:180: error: Unused "type: ignore" comment  [unused-ignore]
       > homeassistant/components/stream/worker.py:597: error: Unused "type: ignore" comment  [unused-ignore]
       > homeassistant/components/stream/worker.py:598: error: Unused "type: ignore" comment  [unused-ignore]
       > homeassistant/components/frontend/__init__.py:404: error: Returning Any from function declared to return "Path"  [no-any-return]
       > homeassistant/components/tts/__init__.py:1163: error: Unused "type: ignore" comment  [unused-ignore]
       > homeassistant/components/tts/__init__.py:1167: error: Unused "type: ignore" comment  [unused-ignore]
       > homeassistant/components/tts/__init__.py:1171: error: Unused "type: ignore" comment  [unused-ignore]
       > homeassistant/components/roborock/coordinator.py:278: error: Argument "status" to "DeviceState" has incompatible type "StatusTrait"; expected "Status"  [arg-type]
       > homeassistant/components/roborock/select.py:95: error: "StatusTrait" has no attribute "water_box_mode_name"; maybe "water_mode_name"?  [attr-defined]
       > homeassistant/components/roborock/select.py:98: error: "int" has no attribute "keys"  [attr-defined]
       > homeassistant/components/roborock/select.py:102: error: "StatusTrait" has no attribute "get_mop_intensity_code"  [attr-defined]
       > homeassistant/components/roborock/select.py:108: error: "StatusTrait" has no attribute "mop_mode_name"; maybe "mop_route_name"?  [attr-defined]
       > homeassistant/components/roborock/select.py:111: error: "int" has no attribute "keys"  [attr-defined]
       > homeassistant/components/roborock/select.py:113: error: "StatusTrait" has no attribute "get_mop_mode_code"  [attr-defined]
       > Found 27 errors in 10 files (checked 17 source files)
       For full logs, run:
            nix log /nix/store/rqnnn52hbc5b8m3wwzi0g675ws7884c9-homeassistant-test-roborock-2026.2.3.drv
```

**Downgraded**

```
error: builder for '/nix/store/p5rw5f498ldjpncpxlj25y24ynflkdm2-homeassistant-test-roborock-2026.2.3.drv' failed with exit code 1;
       last 30 log lines:
       > patching file tests/components/ffmpeg/test_init.py
       > Hunk #1 succeeded at 86 with fuzz 2 (offset -1 lines).
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: fixupPhase
       > Executing pythonRemoveTestsDir
       > Finished executing pythonRemoveTestsDir
       > Running phase: installCheckPhase
       > homeassistant/components/http/static.py:27: error: Function is missing a type annotation for one or more arguments  [no-untyped-def]
       > homeassistant/components/matter/entity.py:274: error: Returning Any from function declared to return "str"  [no-any-return]
       > homeassistant/components/recorder/db_schema.py:195: error: Unused "type: ignore" comment  [unused-ignore]
       > homeassistant/components/recorder/db_schema.py:209: error: Unused "type: ignore" comment  [unused-ignore]
       > homeassistant/components/recorder/db_schema.py:214: error: Unused "type: ignore" comment  [unused-ignore]
       > homeassistant/components/stream/recorder.py:111: error: Unused "type: ignore" comment  [unused-ignore]
       > homeassistant/components/stream/recorder.py:134: error: Unused "type: ignore" comment  [unused-ignore]
       > homeassistant/components/stream/recorder.py:139: error: Unused "type: ignore" comment  [unused-ignore]
       > homeassistant/components/stream/recorder.py:146: error: Unused "type: ignore" comment  [unused-ignore]
       > homeassistant/components/stream/recorder.py:147: error: Unused "type: ignore" comment  [unused-ignore]
       > homeassistant/components/recorder/util.py:450: error: Unused "type: ignore" comment  [unused-ignore]
       > homeassistant/components/recorder/util.py:451: error: Unused "type: ignore" comment  [unused-ignore]
       > homeassistant/components/recorder/util.py:453: error: Unused "type: ignore" comment  [unused-ignore]
       > homeassistant/components/stream/worker.py:180: error: Unused "type: ignore" comment  [unused-ignore]
       > homeassistant/components/stream/worker.py:597: error: Unused "type: ignore" comment  [unused-ignore]
       > homeassistant/components/stream/worker.py:598: error: Unused "type: ignore" comment  [unused-ignore]
       > homeassistant/components/frontend/__init__.py:404: error: Returning Any from function declared to return "Path"  [no-any-return]
       > homeassistant/components/tts/__init__.py:1163: error: Unused "type: ignore" comment  [unused-ignore]
       > homeassistant/components/tts/__init__.py:1167: error: Unused "type: ignore" comment  [unused-ignore]
       > homeassistant/components/tts/__init__.py:1171: error: Unused "type: ignore" comment  [unused-ignore]
       > Found 20 errors in 8 files (checked 17 source files)
       For full logs, run:
            nix log /nix/store/p5rw5f498ldjpncpxlj25y24ynflkdm2-homeassistant-test-roborock-2026.2.3.drv
```

We can obviously see that "just run the mypy linter" is not the silver bullet (ie. it fails in both), but we can clearly see how it would have caught this.

I reckon if possible, it would be good to take advantage of the fairly decent looking typings between these projects? Home assistant runs mypy in CI too, so it *should* work (at least one of these is due to our patch causing a linting error, I can only assume the unused-ignore part is probably covered in the pyproject or something)

[Here's an example partial run of mypy on upstream's CI, showing that it should be possible and expected we can pass these checks.](https://github.com/home-assistant/core/actions/runs/23156426526/job/67272537679)
