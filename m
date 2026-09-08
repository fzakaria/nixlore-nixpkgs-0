From: "johnrichardrinehart" <johnrichardrinehart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audacity_4: init at 4.0.0
Date: Tue, 08 Sep 2026 08:42:14 +0000
Message-ID: <559623.c5581973579@nixpkgs.nixlore.dev>
In-Reply-To: <559623@nixpkgs.nixlore.dev>
References: <559623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559623#issuecomment-5581973579
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The aarch64-linux to x86_64-linux cross-build and local execution checks now pass with two follow-up fixes: Qt Declarative host-tool discovery in #561181, and Audacity host-tool selection in #561198.

The unmodified cross-build first failed on mixed native/target Qt setup hooks, then exposed missing Qt Quick in the cross-built dependency. Both causes are addressed separately. The resulting x86_64 executable ran locally: `--long-version` and `--plugin-registration-self-test` exited 0. This is startup/initialization coverage, not a recording test.
