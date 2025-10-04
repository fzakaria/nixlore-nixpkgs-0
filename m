From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Python.gst-python: fixes, gst_all_1.gst-plugins-rs: disable broken test on Darwin
Date: Sat, 04 Oct 2025 09:21:50 +0000
Message-ID: <448371.r3301705335@nixpkgs.nixlore.dev>
In-Reply-To: <448371@nixpkgs.nixlore.dev>
References: <448371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448371#pullrequestreview-3301705335
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks.

> Fetches sources from GitLab rather than using `fetchurl` (the latter doesn't have a consistently stable hash)

Are you sure? These are signed tarballs on download server, last modified at 2025-03-11 20:23 according to the [file listing](https://gstreamer.freedesktop.org/src/gst-python/) so if they changed, something nefarious might be going on.

I tried to verify the checksum locally and it matches to the one in the Nix expression and in the `sha256sum` file on the download server

```ShellSession
$ sha256sum gst-python-1.26.0.tar.xz 
e5046a05d77abb15671ad01cd1908d17d62e5a06f5d7841be4342ade2a3fb8db  gst-python-1.26.0.tar.xz

$ nix hash convert --hash-algo sha256 e5046a05d77abb15671ad01cd1908d17d62e5a06f5d7841be4342ade2a3fb8db
sha256-5QRqBdd6uxVnGtAc0ZCNF9YuWgb114Qb5DQq3io/uNs=
```

Generally, I prefer to use whatever download method upstream recommends, as it is likely the best tested one and in this case it is the tarball (https://gstreamer.freedesktop.org/modules/gst-python.html). The Freedesktop GitLab instance was also pretty unstable in the past.
