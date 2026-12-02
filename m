From: "TimotheFCN" <TimotheFCN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rbw: change source to use new supported fork
Date: Wed, 02 Dec 2026 18:54:40 +0000
Message-ID: <594969.c7355337622@nixpkgs.nixlore.dev>
In-Reply-To: <594969@nixpkgs.nixlore.dev>
References: <594969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594969#issuecomment-7355337622
X-GitHub-Login: TimotheFCN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, I'm the one maintaining rbw-ng. Thanks @leiserfg for opening this, and @GideonBear, honestly I think you have a point.

The fork is pretty new, so I get not wanting to swap everyone over right away. It started with the PRs that had been sitting on the original repo (including yours, Gideon), plus a few things on top like the SSH agent running as a service. Commands, config and the local database work exactly the same, so it's a drop-in replacement.

That said, leaving `rbw` as is isn't great either. Bitwarden and Vaultwarden changed things since the last release, and for some people it just doesn't work anymore: accounts without 2FA can't log in from a new device (doy/rbw#318), login fails on recent Vaultwarden with recovery codes (doy/rbw#329), and adding or editing entries fails on Vaultwarden 1.37 (doy/rbw#386). Those fixes were all PRs from other people that rbw-ng merged.

Going forward, the idea is to stay close to the original and keep up with Bitwarden/Vaultwarden. In the short term I mostly want to work on perf and security improvements. Longer term, I'd like rbw to be easy to plug into other projects. For example, the Ardia browser is adding Bitwarden support through the official `bw` CLI, and I think rbw would be a better fit there. It now has JSON output and stable error codes for that, which I'm also using for an experimental desktop client, Fastwarden.

So I see two options: switch `rbw` to rbw-ng as this PR does, or add rbw-ng as a separate package so people hitting these issues can opt in, and revisit later. I'm fine with either, and happy to help maintain it on the nixpkgs side.
