From: "MH0386" <MH0386@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cagent: init at 1.19.0
Date: Sun, 25 Jan 2026 16:54:02 +0000
Message-ID: <479102.c3796942518@nixpkgs.nixlore.dev>
In-Reply-To: <479102@nixpkgs.nixlore.dev>
References: <479102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479102#issuecomment-3796942518
X-GitHub-Login: MH0386
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh I'm sorry, I confused `doCheck` and `doInstallCheck`. First of all, set:
> 
> ```nix
> # Fails due to sandbox not providing /etc/protocols file
> doInstallCheck = !stdenv.hostPlatform.isDarwin;
> ```
> 
> As for `doCheck`, generally speaking `buildGoModule` doesn't run Go tests by default, but enabling them is encouraged. If you are sure that a substantial amount of them requires network connection then it is a good idea to explicitly set `doCheck = false;` and explaining that in Nix comment. You sort of did that, but the `excludedPackages` is confusing - if you are disabling the tests totally due to internet requirement, and the `excludedPackages` simply cause additional issues with the tests, but not the actual build, then there's no use in excluding these packages. I hope I explained well.

As for `doCheck`, it raises this long error when it is enabled.
```
buildPhase completed in 1 minutes 23 seconds
Running phase: checkPhase
ok      github.com/docker/cagent/cmd/root       0.043s
--- FAIL: TestExec_OpenAI (0.00s)
    cagent_exec_test.go:16: 
                Error Trace:    /build/source/e2e/cagent_exec_test.go:112
                                                        /build/source/e2e/cagent_exec_test.go:16
                Error:          Received unexpected error:
                                failed to get models: failed to create cache directory: mkdir /homeless-shelter: permission denied
                Test:           TestExec_OpenAI
--- FAIL: TestExec_OpenAI_ToolCall (0.00s)
    cagent_exec_test.go:22: 
                Error Trace:    /build/source/e2e/cagent_exec_test.go:112
                                                        /build/source/e2e/cagent_exec_test.go:22
                Error:          Received unexpected error:
                                failed to get models: failed to create cache directory: mkdir /homeless-shelter: permission denied
                Test:           TestExec_OpenAI_ToolCall
--- FAIL: TestExec_OpenAI_HideToolCalls (0.00s)
    cagent_exec_test.go:28: 
                Error Trace:    /build/source/e2e/cagent_exec_test.go:112
                                                        /build/source/e2e/cagent_exec_test.go:28
                Error:          Received unexpected error:
                                failed to get models: failed to create cache directory: mkdir /homeless-shelter: permission denied
                Test:           TestExec_OpenAI_HideToolCalls
--- FAIL: TestExec_OpenAI_gpt5 (0.00s)
    cagent_exec_test.go:34: 
                Error Trace:    /build/source/e2e/cagent_exec_test.go:112
                                                        /build/source/e2e/cagent_exec_test.go:34
                Error:          Received unexpected error:
                                failed to get models: failed to create cache directory: mkdir /homeless-shelter: permission denied
                Test:           TestExec_OpenAI_gpt5
--- FAIL: TestExec_OpenAI_gpt5_1 (0.00s)
    cagent_exec_test.go:40: 
                Error Trace:    /build/source/e2e/cagent_exec_test.go:112
                                                        /build/source/e2e/cagent_exec_test.go:40
                Error:          Received unexpected error:
                                failed to get models: failed to create cache directory: mkdir /homeless-shelter: permission denied
                Test:           TestExec_OpenAI_gpt5_1
--- FAIL: TestExec_OpenAI_gpt5_codex (0.00s)
    cagent_exec_test.go:46: 
                Error Trace:    /build/source/e2e/cagent_exec_test.go:112
                                                        /build/source/e2e/cagent_exec_test.go:46
                Error:          Received unexpected error:
                                failed to get models: failed to create cache directory: mkdir /homeless-shelter: permission denied
                Test:           TestExec_OpenAI_gpt5_codex
--- FAIL: TestExec_Anthropic (0.00s)
    cagent_exec_test.go:52: 
                Error Trace:    /build/source/e2e/cagent_exec_test.go:112
                                                        /build/source/e2e/cagent_exec_test.go:52
                Error:          Received unexpected error:
                                failed to get models: failed to create cache directory: mkdir /homeless-shelter: permission denied
                Test:           TestExec_Anthropic
--- FAIL: TestExec_Anthropic_ToolCall (0.00s)
    cagent_exec_test.go:58: 
                Error Trace:    /build/source/e2e/cagent_exec_test.go:112
                                                        /build/source/e2e/cagent_exec_test.go:58
                Error:          Received unexpected error:
                                failed to get models: failed to create cache directory: mkdir /homeless-shelter: permission denied
                Test:           TestExec_Anthropic_ToolCall
--- FAIL: TestExec_Gemini (0.00s)
    cagent_exec_test.go:64: 
                Error Trace:    /build/source/e2e/cagent_exec_test.go:112
                                                        /build/source/e2e/cagent_exec_test.go:64
                Error:          Received unexpected error:
                                failed to get models: failed to create cache directory: mkdir /homeless-shelter: permission denied
                Test:           TestExec_Gemini
--- FAIL: TestExec_Gemini_ToolCall (0.00s)
    cagent_exec_test.go:70: 
                Error Trace:    /build/source/e2e/cagent_exec_test.go:112
                                                        /build/source/e2e/cagent_exec_test.go:70
                Error:          Received unexpected error:
                                failed to get models: failed to create cache directory: mkdir /homeless-shelter: permission denied
                Test:           TestExec_Gemini_ToolCall
--- FAIL: TestExec_Mistral (0.00s)
    cagent_exec_test.go:76: 
                Error Trace:    /build/source/e2e/cagent_exec_test.go:112
                                                        /build/source/e2e/cagent_exec_test.go:76
                Error:          Received unexpected error:
                                failed to get models: failed to create cache directory: mkdir /homeless-shelter: permission denied
                Test:           TestExec_Mistral
--- FAIL: TestExec_Mistral_ToolCall (0.00s)
    cagent_exec_test.go:82: 
                Error Trace:    /build/source/e2e/cagent_exec_test.go:112
                                                        /build/source/e2e/cagent_exec_test.go:82
                Error:          Received unexpected error:
                                failed to get models: failed to create cache directory: mkdir /homeless-shelter: permission denied
                Test:           TestExec_Mistral_ToolCall
--- FAIL: TestExec_ToolCallsNeedAcceptance (0.00s)
    cagent_exec_test.go:88: 
                Error Trace:    /build/source/e2e/cagent_exec_test.go:112
                                                        /build/source/e2e/cagent_exec_test.go:88
                Error:          Received unexpected error:
                                failed to get models: failed to create cache directory: mkdir /homeless-shelter: permission denied
                Test:           TestExec_ToolCallsNeedAcceptance
--- FAIL: TestMCP_SingleAgent (0.00s)
    cagent_mcp_test.go:23: 
                Error Trace:    /build/source/e2e/cagent_mcp_test.go:23
                Error:          Received unexpected error:
                                failed to get models: failed to create cache directory: mkdir /homeless-shelter: permission denied
                Test:           TestMCP_SingleAgent
                Messages:       Failed to load agent
--- FAIL: TestRuntime_OpenAI_Basic (0.00s)
    runtime_test.go:24: 
                Error Trace:    /build/source/e2e/runtime_test.go:24
                Error:          Received unexpected error:
                                failed to get models: failed to create cache directory: mkdir /homeless-shelter: permission denied
                Test:           TestRuntime_OpenAI_Basic
--- FAIL: TestDebug_Toolsets_None (0.00s)
    cagent_debug_test.go:18: 
                Error Trace:    /build/source/e2e/cagent_debug_test.go:46
                                                        /build/source/e2e/cagent_debug_test.go:18
                Error:          Received unexpected error:
                                failed to get models: failed to create cache directory: mkdir /homeless-shelter: permission denied
                Test:           TestDebug_Toolsets_None
--- FAIL: TestMCP_MultiAgent (0.00s)
    cagent_mcp_test.go:46: 
                Error Trace:    /build/source/e2e/cagent_mcp_test.go:46
                Error:          Received unexpected error:
                                failed to get models: failed to create cache directory: mkdir /homeless-shelter: permission denied
                Test:           TestMCP_MultiAgent
                Messages:       Failed to load team
--- FAIL: TestRuntime_Mistral_Basic (0.00s)
    runtime_test.go:47: 
                Error Trace:    /build/source/e2e/runtime_test.go:47
                Error:          Received unexpected error:
                                failed to get models: failed to create cache directory: mkdir /homeless-shelter: permission denied
                Test:           TestRuntime_Mistral_Basic
--- FAIL: TestA2AServer_AgentCard (0.00s)
    cagent_a2a_test.go:45: 
                Error Trace:    /build/source/e2e/cagent_a2a_test.go:241
                                                        /build/source/e2e/cagent_a2a_test.go:45
                Error:          Received unexpected error:
                                Get "http://localhost:46039/.well-known/agent-card.json": read tcp [::1]:60740->[::1]:46039: read: connection reset by peer
                Test:           TestA2AServer_AgentCard
--- FAIL: TestDebug_Toolsets_Todo (0.00s)
    cagent_debug_test.go:26: 
                Error Trace:    /build/source/e2e/cagent_debug_test.go:46
                                                        /build/source/e2e/cagent_debug_test.go:26
                Error:          Received unexpected error:
                                failed to get models: failed to create cache directory: mkdir /homeless-shelter: permission denied
                Test:           TestDebug_Toolsets_Todo
--- FAIL: TestA2AServer_Invoke (120.02s)
    cagent_a2a_test.go:59: 
                Error Trace:    /build/source/e2e/cagent_a2a_test.go:241
                                                        /build/source/e2e/cagent_a2a_test.go:59
                Error:          Received unexpected error:
                                Get "http://localhost:36631/.well-known/agent-card.json": read tcp [::1]:41466->[::1]:36631: read: connection reset by peer
                Test:           TestA2AServer_Invoke
--- FAIL: TestA2AServer_MultiAgent (120.02s)
    cagent_a2a_test.go:173: 
                Error Trace:    /build/source/e2e/cagent_a2a_test.go:241
                                                        /build/source/e2e/cagent_a2a_test.go:173
                Error:          Received unexpected error:
                                Get "http://localhost:37379/.well-known/agent-card.json": read tcp [::1]:54168->[::1]:37379: read: connection reset by peer
                Test:           TestA2AServer_MultiAgent
--- FAIL: TestA2AServer_MultipleRequests (120.02s)
    cagent_a2a_test.go:115: 
                Error Trace:    /build/source/e2e/cagent_a2a_test.go:241
                                                        /build/source/e2e/cagent_a2a_test.go:115
                Error:          Received unexpected error:
                                Get "http://localhost:39529/.well-known/agent-card.json": read tcp [::1]:33234->[::1]:39529: read: connection reset by peer
                Test:           TestA2AServer_MultipleRequests
FAIL
FAIL    github.com/docker/cagent/e2e    120.090s
FAIL
error: Cannot build '/nix/store/5p1akapmzg23hjbn2sss47hvb0n6fm46-cagent-1.19.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/4bx0klgb552xlq2yj213cq0ss40ga5sf-cagent-1.19.0
       Last 25 log lines:
       >              Test:           TestDebug_Toolsets_Todo
       > --- FAIL: TestA2AServer_Invoke (120.02s)
       >     cagent_a2a_test.go:59:
       >             Error Trace:    /build/source/e2e/cagent_a2a_test.go:241
       >                                                        /build/source/e2e/cagent_a2a_test.go:59
       >                 Error:          Received unexpected error:
       >                              Get "http://localhost:36631/.well-known/agent-card.json": read tcp [::1]:41466->[::1]:36631: read: connection reset by peer
       >             Test:           TestA2AServer_Invoke
       > --- FAIL: TestA2AServer_MultiAgent (120.02s)
       >     cagent_a2a_test.go:173:
       >           Error Trace:    /build/source/e2e/cagent_a2a_test.go:241
       >                                                        /build/source/e2e/cagent_a2a_test.go:173
       >                Error:          Received unexpected error:
       >                              Get "http://localhost:37379/.well-known/agent-card.json": read tcp [::1]:54168->[::1]:37379: read: connection reset by peer
       >             Test:           TestA2AServer_MultiAgent
       > --- FAIL: TestA2AServer_MultipleRequests (120.02s)
       >     cagent_a2a_test.go:115:
       >                 Error Trace:    /build/source/e2e/cagent_a2a_test.go:241
       >                                                        /build/source/e2e/cagent_a2a_test.go:115
       >                Error:          Received unexpected error:
       >                              Get "http://localhost:39529/.well-known/agent-card.json": read tcp [::1]:33234->[::1]:39529: read: connection reset by peer
       >             Test:           TestA2AServer_MultipleRequests
       > FAIL
       > FAIL        github.com/docker/cagent/e2e    120.090s
       > FAIL
       For full logs, run:
         nix log /nix/store/5p1akapmzg23hjbn2sss47hvb0n6fm46-cagent-1.19.0.drv
```

So, it should be disabled.
