From: "BerriJ" <BerriJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beszel: 0.18.7 -> 0.20.0
Date: Thu, 10 Sep 2026 20:56:43 +0000
Message-ID: <561555.c5625327594@nixpkgs.nixlore.dev>
In-Reply-To: <561555@nixpkgs.nixlore.dev>
References: <561555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561555#issuecomment-5625327594
X-GitHub-Login: BerriJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failing `TestFirstUserCreation` test seems to be a key mismatch. But I don't really know how to debug it further. Please consider the full log below.

TestFirstUserCreation Test Log
```log
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/yrnkc9f4nk8xsp3k9x3x1xsqrvkv4k7k-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Building subPackage .
Building subPackage ./agent
Building subPackage ./agent/battery
Building subPackage ./agent/deltatracker
Building subPackage ./agent/health
Building subPackage ./agent/tools/fetchsmartctl
Building subPackage ./agent/utils
Building subPackage ./agent/zfs
Building subPackage ./internal/alerts
Building subPackage ./internal/cmd/agent
Building subPackage ./internal/cmd/hub
Building subPackage ./internal/common
Building subPackage ./internal/entities/container
Building subPackage ./internal/entities/smart
Building subPackage ./internal/entities/system
Building subPackage ./internal/entities/systemd
Building subPackage ./internal/entities/zfs
Building subPackage ./internal/ghupdate
Building subPackage ./internal/hub
Building subPackage ./internal/hub/config
Building subPackage ./internal/hub/expirymap
Building subPackage ./internal/hub/heartbeat
Building subPackage ./internal/hub/systems
Building subPackage ./internal/hub/transport
Building subPackage ./internal/hub/utils
Building subPackage ./internal/hub/ws
Building subPackage ./internal/migrations
Building subPackage ./internal/records
Building subPackage ./internal/site
Building subPackage ./internal/tests
Building subPackage ./internal/users
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
ok  	github.com/henrygd/beszel/agent	1.524s
ok  	github.com/henrygd/beszel/agent/battery	0.004s
ok  	github.com/henrygd/beszel/agent/deltatracker	0.003s
ok  	github.com/henrygd/beszel/agent/health	0.002s
ok  	github.com/henrygd/beszel/agent/utils	0.005s
ok  	github.com/henrygd/beszel/agent/zfs	0.028s
ok  	github.com/henrygd/beszel/internal/alerts	18.455s
ok  	github.com/henrygd/beszel/internal/cmd/agent	0.007s
ok  	github.com/henrygd/beszel/internal/entities/smart	0.002s
ok  	github.com/henrygd/beszel/internal/entities/system	0.003s
ok  	github.com/henrygd/beszel/internal/entities/systemd	0.004s
ok  	github.com/henrygd/beszel/internal/ghupdate	0.004s
2026/09/10 20:48:28 INFO Data directory path=/build/TestAgentWebSocketIntegrationempty_fingerprint_-_agent_sets_fin2763831806/001
2026/09/10 20:48:28 WARN Using most active device for root I/O; set FILESYSTEM to override device=nvme0n1
2026/09/10 20:48:28 INFO WebSocket connected host=127.0.0.1:45279
2026/09/10 20:48:28 INFO Data directory path=/build/TestAgentWebSocketIntegrationmatching_fingerprint_should_be_acc3575024053/001
2026/09/10 20:48:28 WARN Using most active device for root I/O; set FILESYSTEM to override device=nvme0n1
2026/09/10 20:48:28 INFO WebSocket connected host=127.0.0.1:45279
2026/09/10 20:48:28 INFO Data directory path=/build/TestAgentWebSocketIntegrationfingerprint_mismatch_should_be_rej2243213776/001
2026/09/10 20:48:28 WARN Using most active device for root I/O; set FILESYSTEM to override device=nvme0n1
2026/09/10 20:48:28 INFO WebSocket connected host=127.0.0.1:45279
2026/09/10 20:48:28 WARN Connection closed err="connection closed, code=1000, reason=fingerprint mismatch"
2026/09/10 20:48:28 WARN Disconnected from hub
2026/09/10 20:48:29 INFO Data directory path=/build/TestAgentWebSocketIntegrationinvalid_token_should_be_rejected468601881/001
2026/09/10 20:48:29 WARN Using most active device for root I/O; set FILESYSTEM to override device=nvme0n1
2026/09/10 20:48:29 WARN WebSocket connection failed err="unexpected status code: 401"
2026/09/10 20:48:29 INFO Starting SSH server addr=127.0.0.1:45032 network=tcp
2026/09/10 20:48:29 INFO Data directory path=/build/TestAgentWebSocketIntegrationwrong_SSH_key_should_be_rejected2010996172/001
2026/09/10 20:48:29 WARN Using most active device for root I/O; set FILESYSTEM to override device=nvme0n1
2026/09/10 20:48:29 ERROR Error handling message err="invalid signature - check KEY value"
2026/09/10 20:48:29 WARN Connection closed err="connection closed, code=1000, reason="
2026/09/10 20:48:29 WARN Connection closed err="connection closed, code=1000, reason="
2026/09/10 20:48:29 WARN Disconnected from hub
2026/09/10 20:48:29 WARN Disconnected from hub
2026/09/10 20:48:29 INFO Data directory path=/build/TestMultipleSystemsWithSameUniversalTokenfirst_system_with_univ2779484860/001
2026/09/10 20:48:29 WARN Using most active device for root I/O; set FILESYSTEM to override device=nvme0n1
2026/09/10 20:48:29 INFO WebSocket connected host=127.0.0.1:40169
2026/09/10 20:48:29 INFO Data directory path=/build/TestMultipleSystemsWithSameUniversalTokensame_system_reconnecti3239646813/001
2026/09/10 20:48:29 WARN Using most active device for root I/O; set FILESYSTEM to override device=nvme0n1
2026/09/10 20:48:29 INFO WebSocket connected host=127.0.0.1:40169
2026/09/10 20:48:29 WARN Connection closed err="connection closed, code=1000, reason="
2026/09/10 20:48:29 WARN Disconnected from hub
2026/09/10 20:48:29 INFO Data directory path=/build/TestMultipleSystemsWithSameUniversalTokendifferent_system_with_1788947187/001
2026/09/10 20:48:29 WARN Using most active device for root I/O; set FILESYSTEM to override device=nvme0n1
2026/09/10 20:48:29 INFO WebSocket connected host=127.0.0.1:40169
2026/09/10 20:48:29 WARN Connection closed err="connection closed, code=1000, reason="
2026/09/10 20:48:29 WARN Disconnected from hub
2026/09/10 20:48:29 WARN Connection closed err="connection closed, code=1000, reason="
2026/09/10 20:48:29 WARN Disconnected from hub
2026/09/10 20:48:29 INFO Data directory path=/build/TestPermanentUniversalTokenFromDB2109711579/002
2026/09/10 20:48:29 WARN Using most active device for root I/O; set FILESYSTEM to override device=nvme0n1
2026/09/10 20:48:29 INFO WebSocket connected host=127.0.0.1:46329
2026/09/10 20:48:29 WARN Connection closed err="connection closed, code=1000, reason="
2026/09/10 20:48:29 WARN Disconnected from hub
--- FAIL: TestFirstUserCreation (0.20s)
    --- FAIL: TestFirstUserCreation/CreateUserEndpoint_available_when_no_users_exist (0.20s)
        --- FAIL: TestFirstUserCreation/CreateUserEndpoint_available_when_no_users_exist/POST_/create-user_-_should_not_be_available_when_users_exist (0.00s)
panic: pattern "GET /_/extensions.js" (registered at /build/source/vendor/github.com/pocketbase/pocketbase/tools/router/router.go:131) conflicts with pattern "GET /_/extensions.js" (registered at /build/source/vendor/github.com/pocketbase/pocketbase/tools/router/router.go:131):
	GET /_/extensions.js matches the same requests as GET /_/extensions.js [recovered, repanicked]

goroutine 9197 [running]:
testing.tRunner.func1.2({0x2275dc0, 0x2761008d41d0})
	/nix/store/s365s84b3hysnazdw7h0lcyk5hfizrny-go-1.27.1/share/go/src/testing/testing.go:2123 +0x232
testing.tRunner.func1()
	/nix/store/s365s84b3hysnazdw7h0lcyk5hfizrny-go-1.27.1/share/go/src/testing/testing.go:2126 +0x329
panic({0x2275dc0?, 0x2761008d41d0?})
	/nix/store/s365s84b3hysnazdw7h0lcyk5hfizrny-go-1.27.1/share/go/src/runtime/panic.go:859 +0x125
net/http.(*ServeMux).register(...)
	/nix/store/s365s84b3hysnazdw7h0lcyk5hfizrny-go-1.27.1/share/go/src/net/http/server.go:2957
net/http.(*ServeMux).HandleFunc(0x28?, {0x27610099f1b8?, 0x2761008ccd20?}, 0x1132919?)
	/nix/store/s365s84b3hysnazdw7h0lcyk5hfizrny-go-1.27.1/share/go/src/net/http/server.go:2931 +0x5e
github.com/pocketbase/pocketbase/tools/router.(*Router[...]).loadMux(0x179cea0, 0x276100c70cc0, 0x2761008a2dc0, {0x276100aa8d98, 0x1, 0x1})
	/build/source/vendor/github.com/pocketbase/pocketbase/tools/router/router.go:131 +0x6a5
github.com/pocketbase/pocketbase/tools/router.(*Router[...]).loadMux(0x179cea0, 0x276100c70cc0, 0x276100ba9770, {0x0, 0x0, 0x0})
	/build/source/vendor/github.com/pocketbase/pocketbase/tools/router/router.go:87 +0x26e
github.com/pocketbase/pocketbase/tools/router.(*Router[...]).BuildMux(0x179cea0)
	/build/source/vendor/github.com/pocketbase/pocketbase/tools/router/router.go:76 +0x1f0
github.com/henrygd/beszel/internal/tests.(*ApiScenario).test.func1(0x276100a482a0)
	/build/source/internal/tests/api.go:232 +0x547
github.com/pocketbase/pocketbase/tools/hook.(*Hook[...]).Trigger.func1()
	/build/source/vendor/github.com/pocketbase/pocketbase/tools/hook/hook.go:169 +0x5d
github.com/pocketbase/pocketbase/tools/hook.(*Event).Next(...)
	/build/source/vendor/github.com/pocketbase/pocketbase/tools/hook/event.go:32
github.com/pocketbase/pocketbase/apis.bindUIExtensions.func1(0x276100a482a0)
	/build/source/vendor/github.com/pocketbase/pocketbase/apis/extensions.go:67 +0x91d
github.com/pocketbase/pocketbase/tools/hook.(*Hook[...]).Trigger.func1()
	/build/source/vendor/github.com/pocketbase/pocketbase/tools/hook/hook.go:169 +0x5d
github.com/pocketbase/pocketbase/tools/hook.(*Event).Next(...)
	/build/source/vendor/github.com/pocketbase/pocketbase/tools/hook/event.go:32
github.com/pocketbase/pocketbase/apis.bindUIExtensions.func1(0x276100a482a0)
	/build/source/vendor/github.com/pocketbase/pocketbase/apis/extensions.go:67 +0x91d
github.com/pocketbase/pocketbase/tools/hook.(*Hook[...]).Trigger.func1()
	/build/source/vendor/github.com/pocketbase/pocketbase/tools/hook/hook.go:169 +0x5d
github.com/pocketbase/pocketbase/tools/hook.(*Event).Next(...)
	/build/source/vendor/github.com/pocketbase/pocketbase/tools/hook/event.go:32
github.com/pocketbase/pocketbase/core.(*BaseApp).registerBaseHooks.func3(0x276100a482a0)
	/build/source/vendor/github.com/pocketbase/pocketbase/core/base.go:1417 +0x3d
github.com/pocketbase/pocketbase/tools/hook.(*Hook[...]).Trigger.func1()
	/build/source/vendor/github.com/pocketbase/pocketbase/tools/hook/hook.go:169 +0x5d
github.com/pocketbase/pocketbase/tools/hook.(*Event).Next(...)
	/build/source/vendor/github.com/pocketbase/pocketbase/tools/hook/event.go:32
github.com/henrygd/beszel/internal/hub.(*Hub).StartHub.func1(0x276100a482a0)
	/build/source/internal/hub/hub.go:104 +0x135
github.com/pocketbase/pocketbase/tools/hook.(*Hook[...]).Trigger.func1()
	/build/source/vendor/github.com/pocketbase/pocketbase/tools/hook/hook.go:169 +0x5d
github.com/pocketbase/pocketbase/tools/hook.(*Event).Next(...)
	/build/source/vendor/github.com/pocketbase/pocketbase/tools/hook/event.go:32
github.com/henrygd/beszel/internal/alerts.(*AlertManager).bindEvents.func1(0x276100a482a0)
	/build/source/internal/alerts/alerts.go:138 +0x2a2
github.com/pocketbase/pocketbase/tools/hook.(*Hook[...]).Trigger.func1()
	/build/source/vendor/github.com/pocketbase/pocketbase/tools/hook/hook.go:169 +0x5d
github.com/pocketbase/pocketbase/tools/hook.(*Event).Next(...)
	/build/source/vendor/github.com/pocketbase/pocketbase/tools/hook/event.go:32
github.com/pocketbase/pocketbase/tests.NewTestAppWithConfig.func2(0x276100a482a0)
	/build/source/vendor/github.com/pocketbase/pocketbase/tests/app.go:151 +0x63
github.com/pocketbase/pocketbase/tools/hook.(*Hook[...]).Trigger.func1()
	/build/source/vendor/github.com/pocketbase/pocketbase/tools/hook/hook.go:169 +0x5d
github.com/pocketbase/pocketbase/tools/hook.(*Event).Next(...)
	/build/source/vendor/github.com/pocketbase/pocketbase/tools/hook/event.go:32
github.com/pocketbase/pocketbase/tools/hook.(*Hook[...]).Trigger(0x179d9c0, 0x276100a482a0, {0x276100c57f30, 0x1, 0x1e24de0})
	/build/source/vendor/github.com/pocketbase/pocketbase/tools/hook/hook.go:173 +0x3b8
github.com/henrygd/beszel/internal/tests.(*ApiScenario).test(0x276100c03970, {0x24c0be0, 0x276100a7fd48})
	/build/source/internal/tests/api.go:192 +0x30b
github.com/henrygd/beszel/internal/tests.(*ApiScenario).Test.func1(0x276100a7fd48?)
	/build/source/internal/tests/api.go:120 +0x25
testing.tRunner(0x276100a7fd48, 0x276100576730)
	/nix/store/s365s84b3hysnazdw7h0lcyk5hfizrny-go-1.27.1/share/go/src/testing/testing.go:2193 +0xea
created by testing.(*T).Run in goroutine 8528
	/nix/store/s365s84b3hysnazdw7h0lcyk5hfizrny-go-1.27.1/share/go/src/testing/testing.go:2258 +0x4d4
FAIL	github.com/henrygd/beszel/internal/hub	3.306s
FAIL
```
