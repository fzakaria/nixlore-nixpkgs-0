From: "MH0386" <MH0386@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cagent: init at 1.19.0
Date: Sat, 24 Jan 2026 23:09:17 +0000
Message-ID: <479102.c3795680875@nixpkgs.nixlore.dev>
In-Reply-To: <479102@nixpkgs.nixlore.dev>
References: <479102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479102#issuecomment-3795680875
X-GitHub-Login: MH0386
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The aarch64-darwin build fails similarly. I think it'd be fine to disable that test for Darwin platforms:
> 
> ```nix
> doCheck = !stdenv.hostPlatform.isDarwin;
> ```

This raises a long error on my local Linux machine.

```
error: Cannot build '/nix/store/5p1akapmzg23hjbn2sss47hvb0n6fm46-cagent-1.19.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/4bx0klgb552xlq2yj213cq0ss40ga5sf-cagent-1.19.0
       Last 25 log lines:
       >              Test:           TestA2AServer_MultiAgent
       > --- FAIL: TestA2AServer_MultipleRequests (150.05s)
       >     cagent_a2a_test.go:115:
       >                 Error Trace:    /build/source/e2e/cagent_a2a_test.go:241
       >                                                        /build/source/e2e/cagent_a2a_test.go:115
       >                Error:          Received unexpected error:
       >                              Get "http://localhost:43005/.well-known/agent-card.json": read tcp [::1]:34558->[::1]:43005: read: connection reset by peer
       >             Test:           TestA2AServer_MultipleRequests
       > --- FAIL: TestA2AServer_AgentCard (150.05s)
       >     cagent_a2a_test.go:45:
       >           Error Trace:    /build/source/e2e/cagent_a2a_test.go:241
       >                                                        /build/source/e2e/cagent_a2a_test.go:45
       >                 Error:          Received unexpected error:
       >                              Get "http://localhost:41883/.well-known/agent-card.json": read tcp [::1]:54974->[::1]:41883: read: connection reset by peer
       >             Test:           TestA2AServer_AgentCard
       > --- FAIL: TestA2AServer_Invoke (150.05s)
       >     cagent_a2a_test.go:59:
       >             Error Trace:    /build/source/e2e/cagent_a2a_test.go:241
       >                                                        /build/source/e2e/cagent_a2a_test.go:59
       >                 Error:          Received unexpected error:
       >                              Get "http://localhost:36157/.well-known/agent-card.json": read tcp [::1]:33340->[::1]:36157: read: connection reset by peer
       >             Test:           TestA2AServer_Invoke
       > FAIL
       > FAIL  github.com/docker/cagent/e2e    150.120s
       > FAIL
       For full logs, run:
         nix log /nix/store/5p1akapmzg23hjbn2sss47hvb0n6fm46-cagent-1.19.0.drv
```
