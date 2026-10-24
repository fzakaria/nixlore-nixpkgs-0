From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frigate: patch more hardcoded ffmpeg
Date: Sat, 24 Oct 2026 11:42:36 +0000
Message-ID: <577439.c6383780523@nixpkgs.nixlore.dev>
In-Reply-To: <577439@nixpkgs.nixlore.dev>
References: <577439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577439#issuecomment-6383780523
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not quite sure how to pass config to here yet.

```
frigate/util/classification.py
397:        "/usr/lib/ffmpeg/8.0/bin/ffmpeg", timestamps, temp_dir, cameras
569:            config = FfmpegConfig(path="/usr/lib/ffmpeg/8.0")

frigate/util/media.py
34-SAFETY_THRESHOLD = 0.5
35-
36:FFPROBE_PATH = (
37-    f"/usr/lib/ffmpeg/{DEFAULT_FFMPEG_VERSION}/bin/ffprobe"
38-    if DEFAULT_FFMPEG_VERSION
39-    else "ffprobe"
--
889-        result = sp.run(
890-            [
891:                FFPROBE_PATH,
892-                "-select_streams",
893-                "v:0",
894-                "-show_entries",
```
