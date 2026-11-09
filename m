From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] licenseclassifier: fix panic on send to closed channel
Date: Mon, 09 Nov 2026 20:51:48 +0000
Message-ID: <584927.r5832536480@nixpkgs.nixlore.dev>
In-Reply-To: <584927@nixpkgs.nixlore.dev>
References: <584927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584927#pullrequestreview-5832536480
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. 👍

I managed to provoke the racecondition by inserting `runtime.Gosched()` between `wg.Done()` and `task <- true`. Apparently `time.Sleep(...)` wasn't enough.

Reviewed-by: tnias <tnias@users.noreply.github.com>
