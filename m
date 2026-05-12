From: "lunagl" <lunagl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_stalwart_0.15.5_=E2=86=92_0.16.0_(+ui,spamr?= =?utf-8?q?ules)?=
Date: Tue, 12 May 2026 20:07:21 +0000
Message-ID: <511880.c4434347454@nixpkgs.nixlore.dev>
In-Reply-To: <511880@nixpkgs.nixlore.dev>
References: <511880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511880#issuecomment-4434347454
X-GitHub-Login: lunagl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ungeskriptet awesome, thanks for sharing!

I haven't actually done any work on a Nix module integration, I just put together a quick declarative setup using the container image for local testing purposes.

I didn't have the same issue as I didn't try to import hashes, I simply set a plain-text password in the plan. But it's good to know for future (production) deployments where I might need that.

The problem was actually that I set the admin user's [`roles`](https://stalw.art/docs/ref/object/account/#roles) to `{"@type": "Admin"}` (unmodified output of `stalwart-cli snapshot`), and when trying to log in, the logs showed success authentication (i.e. password was correct), but no authorization to access the WebUI.

After changing the admin user's roles to `{"@type": "Custom", "roleIds": {"#admin-role-id-created-above": true}}` it worked as expected.
Now I'd have to try this again to double check and investigate further, but my guess so far was that it might be caused by skipping the bootstrap process. I'm actually not sure how the special `Admin` role type works, and I'm not aware of any way to mark a role as _the admin role_.
