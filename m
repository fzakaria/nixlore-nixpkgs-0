From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jellyfin-desktop: video no longer plays
Date: Sun, 20 Sep 2026 23:26:22 +0000
Message-ID: <519073.c5753499122@nixpkgs.nixlore.dev>
In-Reply-To: <519073@nixpkgs.nixlore.dev>
References: <519073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/519073#issuecomment-5753499122
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the revert!  
Seems like the QT side tracking was [QTBUG-145344](https://qt-project.atlassian.net/browse/QTBUG-145344).

For me Jellyfin Desktop only uses the HTML video player now, not MPV, accoring to "playback details". So it transcodes in more cases, especially surround audio to stereo AAC.  
I wonder if MPV isn't detected during the build anymore cause I also no longer see any MPV related options in the settings.  

---

I did a bit of digging about the future of Jellyfin Desktop and it seems it's basically not going to be maintained and instead the recommended official-desktop-client is jellyfin-mpv-shim which, as of [v3](https://github.com/jellyfin/jellyfin-mpv-shim/releases/tag/v3.0.0), includes library browsing. Nixpkgs will have v3 [very soon](https://nixpk.gs/pr-tracker.html?pr=562694).

More info:
https://www.reddit.com/r/jellyfin/comments/1vavixi/comment/p0rrfq2/?context=2
https://www.reddit.com/r/jellyfin/comments/1v9rkj4/comment/p0hdl9k/?context=3
