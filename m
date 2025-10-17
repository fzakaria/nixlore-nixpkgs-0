From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.magika: disable imports on aarch64
Date: Fri, 17 Oct 2025 18:21:15 +0000
Message-ID: <452980.c3416618520@nixpkgs.nixlore.dev>
In-Reply-To: <452980@nixpkgs.nixlore.dev>
References: <452980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452980#issuecomment-3416618520
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 452980`
Commit: [`efc56c715a6c7ba9093822c78d9712243645bf55`](https://github.com/NixOS/nixpkgs/commit/efc56c715a6c7ba9093822c78d9712243645bf55) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/efc56c715a6c7ba9093822c78d9712243645bf55..pull/452980/head))
Merge: [`b0a5fa70348957facad989bbb7155f1802fd2af7`](https://github.com/NixOS/nixpkgs/commit/b0a5fa70348957facad989bbb7155f1802fd2af7)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/18600582655

---
### `x86_64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python312Packages.markitdown
- python312Packages.markitdown.dist
- python313Packages.markitdown
- python313Packages.markitdown.dist

  :white_check_mark: 4 packages built:

- magika (python313Packages.magika)
- magika.dist (python313Packages.magika.dist)
- python312Packages.magika
- python312Packages.magika.dist

---

Error logs: `aarch64-linux`

python312Packages.markitdown
<pre>Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: markitdown
Error in cpuinfo: failed to parse the list of possible processors in /sys/devices/system/cpu/possible
Error in cpuinfo: failed to parse the list of present processors in /sys/devices/system/cpu/present
Error in cpuinfo: failed to parse both lists of possible and present processors
terminate called after throwing an instance of &#x27;onnxruntime::OnnxRuntimeException&#x27;
  what():  /build/source/include/onnxruntime/core/common/logging/logging.h:371 static const onnxruntime::logging::Logger&amp; onnxruntime::logging::LoggingManager::DefaultLogger() Attempt to use DefaultLogger but none has been registered.

/nix/store/9a81a9rwwyy3sy9syl9m5s1vh9gakcqh-python-imports-check-hook.sh/nix-support/setup-hook: line 6:   369 Aborted                    (core dumped) ( cd &quot;$pythonImportsCheckOutput&quot; &amp;&amp; /nix/store/n9fq90ybwm7flzhswka4i8siss56g4hq-python3-3.12.11/bin/python3.12 -c &#x27;import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))&#x27; ${pythonImportsCheck[*]} )</pre>

python313Packages.markitdown
<pre>Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: markitdown
Error in cpuinfo: failed to parse the list of possible processors in /sys/devices/system/cpu/possible
Error in cpuinfo: failed to parse the list of present processors in /sys/devices/system/cpu/present
Error in cpuinfo: failed to parse both lists of possible and present processors
terminate called after throwing an instance of &#x27;onnxruntime::OnnxRuntimeException&#x27;
  what():  /build/source/include/onnxruntime/core/common/logging/logging.h:371 static const onnxruntime::logging::Logger&amp; onnxruntime::logging::LoggingManager::DefaultLogger() Attempt to use DefaultLogger but none has been registered.

/nix/store/wg5mjyqxx87vd036lpymh5l267m834g3-python-imports-check-hook.sh/nix-support/setup-hook: line 6:   372 Aborted                    (core dumped) ( cd &quot;$pythonImportsCheckOutput&quot; &amp;&amp; /nix/store/jj007xqxislbfphgwsiirsyxyif0dgss-python3-3.13.7/bin/python3.13 -c &#x27;import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))&#x27; ${pythonImportsCheck[*]} )</pre>
