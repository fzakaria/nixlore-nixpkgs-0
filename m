From: "ekhh" <ekhh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice: set JAVA_HOME
Date: Mon, 10 Aug 2026 04:40:51 +0000
Message-ID: <550768.c5235946408@nixpkgs.nixlore.dev>
In-Reply-To: <550768@nixpkgs.nixlore.dev>
References: <550768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550768#issuecomment-5235946408
X-GitHub-Login: ekhh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Have you tested that it fixes the issue?

Yes. I had tested the implementation using `Zotero_LibreOffice_Integration.oxt`. I removed all mentions of `java` in my configuration and switched between the `master` branch here and that of my fork. The former produced an error message (attached below) whereas the latter did not. I made sure to reboot the machine after each rebuild. The only file that persisted between boot in `${config.xdg.configHome}/libreoffice` was `${config.xdg.configHome}/libreoffice/4/user/registrymodifications.xcu`, which did not contain any Java-related mention. `unopkg add` was used to reinstall the extension each time using a systemd unit.

https://github.com/user-attachments/assets/f26818bc-8596-4d65-9069-15e3d36a6aa7
