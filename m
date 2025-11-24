From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monkeysAudio: add web archive URL for source
Date: Mon, 24 Nov 2025 10:50:05 +0000
Message-ID: <464320.c3570110614@nixpkgs.nixlore.dev>
In-Reply-To: <464320@nixpkgs.nixlore.dev>
References: <464320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464320#issuecomment-3570110614
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm I tested this with `nix-update monkeysAudio --version 11.86`, and it failed with:

```
trying https://monkeysaudio.com/files/MAC_1186_SDK.zip
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   226 100   226   0     0   248     0  --:--:-- --:--:-- --:--:--   248
100  2275   0  2275   0     0  1356     0  --:--:--  0:00:01 --:--:--  8956
unpacking source archive /build/MAC_1186_SDK.zip
[/build/MAC_1186_SDK.zip]
  End-of-central-directory signature not found.  Either this file is not
  a zipfile, or it constitutes one disk of a multi-part archive.  In the
  latter case the central directory and zipfile comment will be found on
  the last disk(s) of this archive.
unzip:  cannot find zipfile directory in one of /build/MAC_1186_SDK.zip or
        /build/MAC_1186_SDK.zip.zip, and cannot find /build/MAC_1186_SDK.zip.ZIP, period.
do not know how to unpack source archive /build/MAC_1186_SDK.zip
```

Meaning the URL didn't exactly return a 404 causing `fetchurl` or whatever to fallback to the other URL. Even when I switched the order of the URLs such that the web archive is first, it failed because version 11.86 is not archived ..

Anyway, I tend to not support this change, as it doesn't seem to help us much.
