From: "mr-bo-jangles" <mr-bo-jangles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] suwayomi-server: 2.1.1867 -> 2.3.2243
Date: Thu, 30 Jul 2026 19:52:12 +0000
Message-ID: <547497.c5135599761@nixpkgs.nixlore.dev>
In-Reply-To: <547497@nixpkgs.nixlore.dev>
References: <547497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547497#issuecomment-5135599761
X-GitHub-Login: mr-bo-jangles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Runtime-tested on NixOS with services.suwayomi-server.

This update needed more than the version/hash bump because Suwayomi 2.3.x switched WebView handling to JCEF/CEF:

- provide a patched JCEF/CEF runtime from nixpkgs' jetbrains.jdk-21 via passthru.kcefRuntime
- symlink that runtime into the path Suwayomi expects, Tachidesk/bin/kcef, so it does not download an unpatched runtime into the state dir
- run under xvfb-run -a for headless systemd services, matching upstream's headless/Docker guidance for CEF requiring X11
- set Java's tmpdir under the service data directory and create the WebUI serve temp directory to avoid /tmp/Tachidesk ownership/collision issues
