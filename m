From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quodlibet: don't use Xine unnecessarily
Date: Tue, 28 Oct 2025 19:06:31 +0000
Message-ID: <456457.c3458068125@nixpkgs.nixlore.dev>
In-Reply-To: <456457@nixpkgs.nixlore.dev>
References: <456457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456457#issuecomment-3458068125
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looking at the diff this disables Xine by default when Gstreamer is enabled. But we don't have the opposite relationship. Is it bad to have both enabled? Should we assert to make sure only one is enabled?

I don't think it does any harm to have both enabled: that has been how quodlibet has been built since 2022, so if it were broken I expect people would have shouted by now!

I spotted this as I was after the `operon` executable; I don't actually use quodlibet as a media player. I was looking through the different derivations to work out which was the most minimal, since `operon` doesn't require any of the GUI or media playback features.

Having just done a little testing, `quodlibet.override { withGstreamerBackend = false; withGstreamerBackend = false; }` produces an `operon` that seems to work just fine, but the media player errors out complaining of the lack of Gstreamer. But `quodlibet-xine` has exactly the same behaviour; it looks like `quodlibet-xine` might be completely broken, which would mean this PR doesn't make anything _worse_, but the fixes needed here are somewhat more substantial!
