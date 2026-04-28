From: "bittner" <bittner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluetooth: add "auto" option to powerOnBoot for persisting power state
Date: Tue, 28 Apr 2026 12:33:45 +0000
Message-ID: <506168.c4335254360@nixpkgs.nixlore.dev>
In-Reply-To: <506168@nixpkgs.nixlore.dev>
References: <506168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506168#issuecomment-4335254360
X-GitHub-Login: bittner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was a good call to not merge immediately! :+1: 

I figured that the implementation is unreliable. There are two weak spots, events prone to failure:

1. The persistence of the bluetooth state at shutdown.
2. Restoring the bluetooth state at boot time.

Thinking further about the first item, it might prove more resilient to persist the state upon every single bluetooth state change immediately. This way we'll restore the "latest active state" even after a hard power failure that prevented a regular shutdown.
