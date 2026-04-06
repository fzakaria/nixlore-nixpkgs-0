From: "ginsanches" <ginsanches@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ovito: crash on launching filechooser on gnome
Date: Mon, 06 Apr 2026 13:34:28 +0000
Message-ID: <507195.c4192530703@nixpkgs.nixlore.dev>
In-Reply-To: <507195@nixpkgs.nixlore.dev>
References: <507195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507195#issuecomment-4192530703
X-GitHub-Login: ginsanches
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hopefully I can provide enough detail, because the cause is a bit vague. The method described to reproduce the error is the exact path I follow, with the addition that Ovito should be launched via the desktop icon. I do notice that your file chooser is different, as if the backend is different.

From what I understand of the issue is that the environment when launched from the desktop icon is a separate environment, and that the path to the org.gtk.Settings.FileChooser seems to not be included in the XDG_DATA_DIRS environment variable when launched via the desktop icon, but is when launching via the shell environment of the terminal. When launching via the terminal with  ```env -u XDG_DATA_DIRS ovito``` I also get the crash with the error of the missing settings schema.

https://github.com/user-attachments/assets/a2032fd6-80f0-4b1e-be1a-6435b66d2ee1
