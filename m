From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: youtube-dl : youtube_dl.utils.RegexNotFoundError: Unable to extract Initial JS player n function name
Date: Tue, 24 May 2022 07:19:13 +0000
Message-ID: <169358.c1135502376@nixpkgs.nixlore.dev>
In-Reply-To: <169358@nixpkgs.nixlore.dev>
References: <169358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169358#issuecomment-1135502376
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Funnily, if I download and run `youtube-dl 2021.12.17` inside steam-run, it works:
```
$ steam-run bash
$ ./youtube-dl --version
2021.12.17
$ ./youtube-dl https://www.youtube.com/watch?v=rYoZgpAEkFs
[youtube] rYoZgpAEkFs: Downloading webpage
WARNING: Requested formats are incompatible for merge and will be merged into mkv.
[download] Destination: Bird Sounds Spectacular  - Morning Bird Song-rYoZgpAEkFs.f248.webm
[download]  14.3% of 530.47MiB at 66.66KiB/s ETA 01:56:21
```

while if I use the version in nixpkgs (also `2021.12.17`), it fails:
```
$ nix run nixpkgs#youtube-dl -- --version
2021.12.17

$ nix run nixpkgs#youtube-dl https://www.youtube.com/watch?v=rYoZgpAEkFs
[youtube] rYoZgpAEkFs: Downloading webpage
[youtube] rYoZgpAEkFs: Downloading player c5a4daa1
ERROR: rYoZgpAEkFs: Traceback (most recent call last):
  File "/nix/store/8givg10d35bhil1m2ksmqqffmbq45g4c-python3.9-youtube-dl-2021.12.17/lib/python3.9/site-packages/youtube_dl/extractor/youtube.py", line 1442, in _n_descramble
    self._player_cache[player_id] = self._extract_n_function(video_id, player_url)
  File "/nix/store/8givg10d35bhil1m2ksmqqffmbq45g4c-python3.9-youtube-dl-2021.12.17/lib/python3.9/site-packages/youtube_dl/extractor/youtube.py", line 1415, in _extract_n_function
    funcname = self._extract_n_function_name(jscode)
  File "/nix/store/8givg10d35bhil1m2ksmqqffmbq45g4c-python3.9-youtube-dl-2021.12.17/lib/python3.9/site-packages/youtube_dl/extractor/youtube.py", line 1396, in _extract_n_function_name
    nfunc_and_idx = self._search_regex(
  File "/nix/store/8givg10d35bhil1m2ksmqqffmbq45g4c-python3.9-youtube-dl-2021.12.17/lib/python3.9/site-packages/youtube_dl/extractor/common.py", line 1012, in _search_regex
    raise RegexNotFoundError('Unable to extract %s' % _name)
youtube_dl.utils.RegexNotFoundError: Unable to extract Initial JS player n function name; please report this issue on https://yt-dl.org/bug . Make sure you are using the latest version; see  https://yt-dl.org/update  on how to update. Be sure to call youtube-dl with the --verbose flag and include its complete output.
 (caused by RegexNotFoundError('Unable to extract \x1b[0;34mInitial JS player n function name\x1b[0m; please report this issue on https://yt-dl.org/bug . Make sure you are using the latest version; see  https://yt-dl.org/update  on how to update. Be sure to call youtube-dl with the --verbose flag and include its complete output.')); please report this issue on https://yt-dl.org/bug . Make sure you are using the latest version; see  https://yt-dl.org/update  on how to update. Be sure to call youtube-dl with the --verbose flag and include its complete output.
```

I'm not sure why the `2021.12.17` downloaded from github works.
