From: "talal" <talal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] losange: init at 0.10.1
Date: Sun, 31 May 2026 15:54:39 +0000
Message-ID: <526191.c4587217627@nixpkgs.nixlore.dev>
In-Reply-To: <526191@nixpkgs.nixlore.dev>
References: <526191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526191#issuecomment-4587217627
X-GitHub-Login: talal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're right, the previous package definition would not run Stremio server.js.

Unlike stremio-linux-shell, Losange does not ship with a server.js file. Instead, it automatically downloads the [version](https://github.com/tymmesyde/Losange/blob/70567473187463b4582272d3b785354ef4e424da/src/constants.rs#L8-L9) of server.js that it requires [at runtime](https://github.com/tymmesyde/Losange/blob/70567473187463b4582272d3b785354ef4e424da/src/server.rs#L12-L42).

I use Vicinae as my desktop launcher which already has [node in its `PATH`](https://github.com/NixOS/nixpkgs/blob/e8e446a361172fe838243958325845d0b845c5e5/pkgs/by-name/vi/vicinae/package.nix#L92-L99). This meant that when I launched Losange using Vicinae, it inherited the `PATH` which had `node` in it and local server would run (`127.0.0.1:11470`) as expected.

I tested this by launching my terminal using my window manager's shortcut instead of Vicinae. After that I launched Losange from my terminal and this time around since Losange did not have `node` in its `PATH`, `server.js` was not runnning and it even showed as offline in Losange's settings panel.

**I have updated the package definition so that Losange has `node` in its `PATH` (similar to `stremio-linux-shell`).**

My bad, sorry for not catching this earlier 😅
