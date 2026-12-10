From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grist-core: 1.7.22 -> 1.7.23
Date: Thu, 10 Dec 2026 13:33:36 +0000
Message-ID: <599321.c7587731661@nixpkgs.nixlore.dev>
In-Reply-To: <599321@nixpkgs.nixlore.dev>
References: <599321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599321#issuecomment-7587731661
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, it seems like the Patch from [gristlabs/grist-core#2847 (changes)](https://github.com/gristlabs/grist-core/pull/2847/changes) doesn't fully fix the gVisor problem, the Test is still failing:
```
machine # [   17.342947] node[775]: Exception: gvisor runsc problem: ["runsc", "-root", "/tmp/runsc", "-rootless", "-network", "none", "run", "_tmp_tmp7lfg9z8m"]
machine # [   17.346162] node[775]: 2026-12-10 13:31:01.562 - debug: ActiveDoc loading 0 tables:  org=docs, email=anon@getgrist.com, userId=1, altSessionId=qdfaU2odcSnRA5ppnhFaaU, access=owners, docId=new~7NFKranZfkY4eFsAJtaBBp
machine # [   17.351448] node[775]: 2026-12-10 13:31:01.568 - warn: ActiveDoc _finishInitialization stopped with SandboxError: [Sandbox] PipeToSandbox is closed:   File "/nix/store/hq7s29qnim4wd7qhv3yakpwbswv54jz5-grist-core-1.7.23/grist-core/sandbox/gvisor/run.py", line 253, in <module>
machine # [   17.356145] node[775]:     raise Exception('gvisor runsc problem: ' + json.dumps(command))
machine # [   17.357676] node[775]: Exception: gvisor runsc problem: ["runsc", "-root", "/tmp/runsc", "-rootless", "-network", "none", "run", "_tmp_tmp7lfg9z8m"]
machine # [   17.360042] node[775]:     at NSandbox._sandboxClosedError (/nix/store/hq7s29qnim4wd7qhv3yakpwbswv54jz5-grist-core-1.7.23/grist-core/_build/app/server/lib/NSandbox.js:386:16)
machine # [   17.362689] node[775]:     at NSandbox._sendData (/nix/store/hq7s29qnim4wd7qhv3yakpwbswv54jz5-grist-core-1.7.23/grist-core/_build/app/server/lib/NSandbox.js:334:24)
machine # [   17.367134] node[775]:     at NSandbox.pyCall (/nix/store/hq7s29qnim4wd7qhv3yakpwbswv54jz5-grist-core-1.7.23/grist-core/_build/app/server/lib/NSandbox.js:173:14)
machine # [   17.369620] node[775]:     at ActiveDoc._rawPyCall (/nix/store/hq7s29qnim4wd7qhv3yakpwbswv54jz5-grist-core-1.7.23/grist-core/_build/app/server/lib/ActiveDoc.js:3184:43) org=docs, email=anon@getgrist.com, userId=1, altSessionId=qdfaU2odcSnRA5ppnhFaaU, access=owners, docId=new~7NFKranZfkY4eFsAJtaBBp
machine # [   17.373976] node[775]: 2026-12-10 13:31:01.572 - error: ActiveDoc ActiveDoc background initialization failed Error: ActiveDoc initialization failed: Error: [Sandbox] PipeToSandbox is closed:   File "/nix/store/hq7s29qnim4wd7qhv3yakpwbswv54jz5-grist-core-1.7.23/grist-core/sandbox/gvisor/run.py", line 253, in <module>
machine # [   17.378711] node[775]:     raise Exception('gvisor runsc problem: ' + json.dumps(command))
machine # [   17.380246] node[775]: Exception: gvisor runsc problem: ["runsc", "-root", "/tmp/runsc", "-rootless", "-network", "none", "run", "_tmp_tmp7lfg9z8m"]
machine # [   17.382548] node[775]:     at ActiveDoc._finishInitialization (/nix/store/hq7s29qnim4wd7qhv3yakpwbswv54jz5-grist-core-1.7.23/grist-core/_build/app/server/lib/ActiveDoc.js:2910:23) org=docs, email=anon@getgrist.com, userId=1, altSessionId=qdfaU2odcSnRA5ppnhFaaU, access=owners, docId=new~7NFKranZfkY4eFsAJtaBBp
machine # [   17.387087] node[775]: 2026-12-10 13:31:01.582 - debug: ActiveDoc finishInitialization done startTs=1796909461299, start=2026-12-10T13:31:01.299Z, org=docs, email=anon@getgrist.com, userId=1, altSessionId=qdfaU2odcSnRA5ppnhFaaU, access=owners, docId=new~7NFKranZfkY4eFsAJtaBBp, mark_metadata=254, mark_userdata=268, mark_end=283
machine # [   17.394092] node[775]: 2026-12-10 13:31:01.610 - warn: Sharing Unable to apply action... SandboxError: [Sandbox] PipeToSandbox is closed:   File "/nix/store/hq7s29qnim4wd7qhv3yakpwbswv54jz5-grist-core-1.7.23/grist-core/sandbox/gvisor/run.py", line 253, in <module>
machine # [   17.398119] node[775]:     raise Exception('gvisor runsc problem: ' + json.dumps(command))
machine # [   17.399663] node[775]: Exception: gvisor runsc problem: ["runsc", "-root", "/tmp/runsc", "-rootless", "-network", "none", "run", "_tmp_tmp7lfg9z8m"]
machine # [   17.403118] node[775]:     at NSandbox._sandboxClosedError (/nix/store/hq7s29qnim4wd7qhv3yakpwbswv54jz5-grist-core-1.7.23/grist-core/_build/app/server/lib/NSandbox.js:386:16)
machine # [   17.405815] node[775]:     at NSandbox._sendData (/nix/store/hq7s29qnim4wd7qhv3yakpwbswv54jz5-grist-core-1.7.23/grist-core/_build/app/server/lib/NSandbox.js:334:24)
machine # [   17.408324] node[775]:     at NSandbox.pyCall (/nix/store/hq7s29qnim4wd7qhv3yakpwbswv54jz5-grist-core-1.7.23/grist-core/_build/app/server/lib/NSandbox.js:173:14)
machine # [   17.410821] node[775]:     at ActiveDoc._rawPyCall (/nix/store/hq7s29qnim4wd7qhv3yakpwbswv54jz5-grist-core-1.7.23/grist-core/_build/app/server/lib/ActiveDoc.js:3184:43)
machine # [   17.414116] node[775]:     at async ActiveDoc.applyActionsToDataEngine (/nix/store/hq7s29qnim4wd7qhv3yakpwbswv54jz5-grist-core-1.7.23/grist-core/_build/app/server/lib/ActiveDoc.js:1840:35)
machine # [   17.416967] node[775]:     at async Sharing._applyActionsToDataEngine (/nix/store/hq7s29qnim4wd7qhv3yakpwbswv54jz5-grist-core-1.7.23/grist-core/_build/app/server/lib/Sharing.js:198:29) access=owners, docId=new~7NFKranZfkY4eFsAJtaBBp
machine # [   17.420483] node[775]: 2026-12-10 13:31:01.618 - debug: ActiveDoc applyUserActions done startTs=1796909461299, start=2026-12-10T13:31:01.299Z, access=owners, docId=new~7NFKranZfkY4eFsAJtaBBp, mark_waitForInit=310, actionDesc=[['AddEmptyTable', null]], mark_accessRulesPreCheck=284, mark_end=319
machine # [   17.426062] node[775]: 2026-12-10 13:31:01.619 - warn: Error during api call to /docs: [Sandbox] PipeToSandbox is closed:   File "/nix/store/hq7s29qnim4wd7qhv3yakpwbswv54jz5-grist-core-1.7.23/grist-core/sandbox/gvisor/run.py", line 253, in <module>
machine # [   17.429857] node[775]:     raise Exception('gvisor runsc problem: ' + json.dumps(command))
machine # [   17.431402] node[775]: Exception: gvisor runsc problem: ["runsc", "-root", "/tmp/runsc", "-rootless", "-network", "none", "run", "_tmp_tmp7lfg9z8m"]
machine # [   17.433692] node[775]:  path=/docs, userId=1, altSessionId=qdfaU2odcSnRA5ppnhFaaU, body=undefined,
[19.50s] cleanup
[19.51s] kill QemuMachine (pid 48)
```
