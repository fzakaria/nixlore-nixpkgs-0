From: "RohanHart" <RohanHart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-workspaces: 2025.0.5296 -> 2025.1.5524-1
Date: Tue, 02 Jun 2026 10:47:35 +0000
Message-ID: <525435.c4601625134@nixpkgs.nixlore.dev>
In-Reply-To: <525435@nixpkgs.nixlore.dev>
References: <525435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525435#issuecomment-4601625134
X-GitHub-Login: RohanHart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That stacktrace looks to be from glib. Running `strace -f -e write --string-limit=200 ./result/bin/workspacesclient` and looking for `GLib-GIO-ERROR` reveals that: `Settings schema 'com.amazon.workspacesclient.dcv.state.window' is not installed`.

Checking the available schemas shows that there's one in a non-standard place which needs to be moved around and compiled.
