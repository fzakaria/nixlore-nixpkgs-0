From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: beszel: Beszel Hub doesn't collect S.M.A.R.T. data
Date: Fri, 24 Apr 2026 21:53:35 +0000
Message-ID: <512864.c4316639491@nixpkgs.nixlore.dev>
In-Reply-To: <512864@nixpkgs.nixlore.dev>
References: <512864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/512864#issuecomment-4316639491
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to build the package without the `testing` tag, but it ends up in this problem:
```log
...
beszel> Running phase: checkPhase
beszel> ok      github.com/henrygd/beszel/agent 0.963s
beszel> ?       github.com/henrygd/beszel/agent/battery [no test files]
beszel> ok      github.com/henrygd/beszel/agent/deltatracker    0.417s
beszel> ?       github.com/henrygd/beszel/agent/health  [no test files]
beszel> ok      github.com/henrygd/beszel/agent/utils   0.843s
beszel> ?       github.com/henrygd/beszel/internal/alerts       [no test files]
beszel> ok      github.com/henrygd/beszel/internal/cmd/agent    0.471s
beszel> ok      github.com/henrygd/beszel/internal/entities/smart       0.419s
beszel> ?       github.com/henrygd/beszel/internal/entities/systemd     [no test files]
beszel> ok      github.com/henrygd/beszel/internal/ghupdate     0.618s
beszel> # github.com/henrygd/beszel/internal/hub_test [github.com/henrygd/beszel/internal/hub.test]
beszel> internal/hub/api_test.go:29:27: undefined: beszelTests.GetHubWithUser
beszel> internal/hub/api_test.go:36:28: undefined: beszelTests.CreateUser
beszel> internal/hub/api_test.go:41:32: undefined: beszelTests.CreateUserWithRole
beszel> internal/hub/api_test.go:45:35: undefined: beszelTests.CreateUserWithRole
beszel> internal/hub/api_test.go:50:32: undefined: beszelTests.CreateSuperuser
beszel> internal/hub/api_test.go:56:29: undefined: beszelTests.CreateRecord
beszel> internal/hub/api_test.go:333:17: undefined: beszelTests.CreateRecord
beszel> internal/hub/api_test.go:535:17: undefined: beszelTests.CreateRecord
beszel> internal/hub/api_test.go:653:25: undefined: beszelTests.NewTestHub
beszel> internal/hub/api_test.go:716:25: undefined: beszelTests.NewTestHub
beszel> internal/hub/api_test.go:716:25: too many errors
beszel> FAIL    github.com/henrygd/beszel/internal/hub [build failed]
beszel> FAIL
```

I guess we need a different method of building the tests then for this to work...

**EDIT**: nvm, the solution was easy... just adding `"-tags=testing"` to the `checkFlags` builds the package!
