From: "ZoomRmc" <ZoomRmc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: FR: setting umask per user respecting GECOS field via security.pam settings
Date: Sun, 28 Sep 2025 22:30:04 +0000
Message-ID: <447021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447021
X-GitHub-Login: ZoomRmc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently there's no available option to effectively set UMASK per user for interactive and non-interactive logins.

You can set the desired umask in the GECOS field via `users.users.<name>.description` field, but it's ignored as nothing reads that field. This is usually achieved with `pam_umask`: https://man7.org/linux/man-pages/man8/pam_umask.8.html

In my case I'd like to use restricted users but also be able to include the administrative accounts in their respective groups to be able to manage their files. For this to work I need to set the umask for those users to `007`, which is more permissive for groups than the current default `0022` (which I'd like to keep).

Related:
- https://github.com/NixOS/nixpkgs/issues/346922
- https://discourse.nixos.org/t/setting-umask-per-user-for-all-shells/50965/2

---
GitHub: https://github.com/NixOS/nixpkgs/issues/447021
