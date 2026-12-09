From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: teams-for-linux: does not exit on SIGTERM
Date: Wed, 09 Dec 2026 17:29:51 +0000
Message-ID: <599839.c7559998045@nixpkgs.nixlore.dev>
In-Reply-To: <599839@nixpkgs.nixlore.dev>
References: <599839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599839#issuecomment-7559998045
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Opened an upstream PR for this: https://github.com/IsmaelMartinez/teams-for-linux/pull/3340

Root cause: because the Nixpkgs package runs `teams-for-linux` with an unpackaged system Electron binary (`app.isPackaged === false`), `electron-log` defaults `transports.ipc.level` to `"silly"`. During systemd shutdown when renderer and zygote processes receive `SIGTERM`, Chromium emits `render-process-gone` while the `RenderFrame` is already disposed, causing shutdown logging to hit `electron-log` IPC forwarding -> `"Error sending from webContents: Render frame was disposed before WebFrameMain could be accessed"` -> `console.error` in an infinite loop until `SIGKILL`.

The upstream PR disables `logConfig.transports.ipc.level` by default and suppresses IPC log forwarding once app shutdown begins.
