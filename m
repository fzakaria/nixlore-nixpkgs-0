From: "XBagon" <XBagon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gate: 0.53.0 -> 0.57.1
Date: Thu, 23 Oct 2025 17:20:35 +0000
Message-ID: <454966.c3438206564@nixpkgs.nixlore.dev>
In-Reply-To: <454966@nixpkgs.nixlore.dev>
References: <454966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454966#issuecomment-3438206564
X-GitHub-Login: XBagon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

some tests which require internet access fail, is it enough to disable them, or should I try to work around that?
I guess fetching the required things beforehand, somehow making the tests pick up on, that the files are already there.

```
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
ok  	go.minekube.com/gate/cmd/gate	0.006s
ok  	go.minekube.com/gate/pkg/command	0.003s
ok  	go.minekube.com/gate/pkg/edition/bedrock/config	0.003s
ok  	go.minekube.com/gate/pkg/edition/bedrock/geyser/floodgate	0.003s
--- FAIL: TestGeyserDownloadAPI (0.00s)
    --- FAIL: TestGeyserDownloadAPI/HEAD_request_for_metadata (0.00s)
        download_test.go:30: HEAD request failed: Head "https://download.geysermc.org/v2/projects/geyser/versions/latest/builds/latest/downloads/standalone": dial tcp: lookup download.geysermc.org on [::1]:53: read udp [::1]:42334->[::1]:53: read: connection refused
    --- FAIL: TestGeyserDownloadAPI/conditional_GET_with_If-Modified-Since (0.00s)
        download_test.go:72: HEAD request failed: Head "https://download.geysermc.org/v2/projects/geyser/versions/latest/builds/latest/downloads/standalone": dial tcp: lookup download.geysermc.org on [::1]:53: read udp [::1]:53409->[::1]:53: read: connection refused
    --- FAIL: TestGeyserDownloadAPI/conditional_GET_with_If-None-Match (0.00s)
        download_test.go:116: HEAD request failed: Head "https://download.geysermc.org/v2/projects/geyser/versions/latest/builds/latest/downloads/standalone": dial tcp: lookup download.geysermc.org on [::1]:53: read udp [::1]:44097->[::1]:53: read: connection refused
--- FAIL: TestDownloadIfNewer (0.00s)
    --- FAIL: TestDownloadIfNewer/download_new_file (0.00s)
        download_test.go:204: downloadIfNewer failed: Get "https://download.geysermc.org/v2/projects/geyser/versions/latest/builds/latest/downloads/standalone": dial tcp: lookup download.geysermc.org on [::1]:53: read udp [::1]:60674->[::1]:53: read: connection refused
    --- FAIL: TestDownloadIfNewer/check_for_updates_when_file_exists (0.00s)
        download_test.go:238: Initial download failed: Get "https://download.geysermc.org/v2/projects/geyser/versions/latest/builds/latest/downloads/standalone": dial tcp: lookup download.geysermc.org on [::1]:53: read udp [::1]:35573->[::1]:53: read: connection refused
    --- FAIL: TestDownloadIfNewer/immediate_second_check_should_not_update (0.00s)
        download_test.go:283: Initial download failed: Get "https://download.geysermc.org/v2/projects/geyser/versions/latest/builds/latest/downloads/standalone": dial tcp: lookup download.geysermc.org on [::1]:53: read udp [::1]:33314->[::1]:53: read: connection refused
FAIL
FAIL	go.minekube.com/gate/pkg/edition/bedrock/geyser/managed	2.090s
FAIL
```
