From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pelican-panel: init, nixos/tests/pelican-panel: init, nixos/pelican-wings: init, pelican-panel: init at 1.0.0-rc.2, pelican-wings: init at 1.0.0-rc.1
Date: Sat, 15 Aug 2026 09:26:59 +0000
Message-ID: <524420.c5301593348@nixpkgs.nixlore.dev>
In-Reply-To: <524420@nixpkgs.nixlore.dev>
References: <524420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524420#issuecomment-5301593348
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I got the wings running and almost everything seems to work, uploading files (surprisingly) works, creating a server works, running it works, the console works, the stats work, and connecting and playing on it works.

~~However, the one major issue I am running into is that uploading anything via the sftp connection will cause the server to fail to start with `java.nio.file.AccessDeniedException` for one of the files I uploaded, I was having this issue with nix-pelican too. I'm not sure why this happens, it's possible it's an issue with pelican itself but I can't find any issues relating to it in the pelican github or discord. I don't think it has anything to do with the reverse proxy I'm using, as I'm connecting directly to the server with it's IP address. That might also be the issue but I'd need to do some further testing.~~

~~I thought this would be a bigger issue than it actually is though, since I didn't know you could drag and drop whole folders into the file list in the web panel, so that works for now I guess. Still wish I knew what was going on with SFTP though.~~

~~edit: Wait I just realized these errors are showing up in the wing's logs while I'm connected via sftp:~~
```console
Aug 15 02:29:28 hostname wings[4036693]:  WARN: [Aug 15 02:29:28.449] Error response from Panel: HttpForbiddenException: Authorization credentials were not correct, please try again. (HTTP/403) ip=localaddress:37288 subsystem=sftp username=nullcube.0fef47d0
Aug 15 02:29:28 hostname wings[4036693]:  WARN: [Aug 15 02:29:28.450] failed to validate user credentials (invalid username or password) ip=localaddress:37288 method=public_key subsystem=sftp username=nullcube.0fef47d0
```
~~This is probably related lol...?~~

Nevermind, I figured I should try a different SFTP client, and it works fine with FileZilla, I was just using Dolphin previously, I should have known better. Oops. I've never had that problem before though, so maybe the wings are just extra sensitive.
