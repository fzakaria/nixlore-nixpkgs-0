From: "Xyz00777" <Xyz00777@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opencode: loosing sessions
Date: Thu, 26 Mar 2026 15:22:07 +0000
Message-ID: <503765.c4135923522@nixpkgs.nixlore.dev>
In-Reply-To: <503765@nixpkgs.nixlore.dev>
References: <503765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/503765#issuecomment-4135923522
X-GitHub-Login: Xyz00777
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After further investigating, I think this could be an upstream OpenCode bug affecting all platforms.

i think OpenCode creates a new database file on version updates instead of migrating existing data:
opencode.db	Original database (contains older sessions)
opencode-stable.db	New database created on version update

It looks like the sessions are not deleted - they're orphaned in the old database file.

Evidence from my system
$ ls -lah ~/.local/share/opencode/*.db*
-rw-r--r-- 1 user users 202M Mar 13 18:48 opencode.db
-rw-r--r-- 1 user users 146M Mar 26 16:13 opencode-stable.db
The opencode.db (202MB) contains all sessions from before the update, but OpenCode now only reads from opencode-stable.db.

Data Storage (persists correctly)
~/.local/share/opencode/
├── opencode.db              # Older database (orphaned)
├── opencode-stable.db      # Current database
├── auth.json               # API keys (persists correctly)
└── storage/                # Session data
~/.local/state/opencode/
└── prompt-history.jsonl    # Prompt history

Most likely the related Upstream Issue
https://github.com/anomalyco/opencode/issues/17765 - Same issue reported for Windows

So i think we cant really do something about that. Sorry for pinging you about that but thanks for the fast reply! If you dont have any further ideas what it could be beside that one, i would close the issue.
