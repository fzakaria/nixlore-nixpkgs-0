From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] forgejo: 15.0.3 -> 15.0.4
Date: Thu, 09 Jul 2026 17:43:58 +0000
Message-ID: <539984.c4927952907@nixpkgs.nixlore.dev>
In-Reply-To: <539984@nixpkgs.nixlore.dev>
References: <539984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539984#issuecomment-4927952907
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found the relevant failure by `nixpkgs-review-gha`:

```
vm-test-run-forgejo-sqlite3> server # [  104.022872] systemd[1]: run-user-998.mount: Deactivated successfully.
vm-test-run-forgejo-sqlite3> server # [  104.032672] systemd[1]: user-runtime-dir@998.service: Deactivated successfully.
vm-test-run-forgejo-sqlite3> server # [  104.037843] systemd[1]: Stopped User Runtime Directory /run/user/998.
vm-test-run-forgejo-sqlite3> server # Error: Failed to get GID for forgejo
vm-test-run-forgejo-sqlite3> server # 
vm-test-run-forgejo-sqlite3> server # Caused by:
vm-test-run-forgejo-sqlite3> server #     Unknown object '/org/freedesktop/login1/user/_998'.
```

But I agree, it's most likely not a forgejo problem at all...
