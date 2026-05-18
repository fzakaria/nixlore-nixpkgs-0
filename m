From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zotero: Use release channel
Date: Mon, 18 May 2026 09:48:17 +0000
Message-ID: <519431.c4476439832@nixpkgs.nixlore.dev>
In-Reply-To: <519431@nixpkgs.nixlore.dev>
References: <519431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519431#issuecomment-4476439832
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't get the build failure on x86_64-darwin. The relevant build script parts are:
```sh
        mkdir "$CONTENTSDIR/Frameworks"
        tar xvf "$CALLDIR/mac/ChannelPrefs.framework.tar.xz" -C "$CONTENTSDIR/Frameworks"
        if [ "$UPDATE_CHANNEL" != "source" ]; then
                "$CALLDIR/mac/set-channel-prefs-channel" "$CONTENTSDIR/Frameworks/ChannelPrefs.framework/ChannelPrefs" source $UPDATE_CHANNEL
        fi
```
And `set-channel-prefs-channel`:
```sh
binary=$1
from_channel=$2
to_channel=$3
# `strings` has a 4-character minimum by default, but we need 3 for 'dev'
strings_cmd="strings -n 3"

if [ ${#to_channel} -gt 7 ]; then
        echo "Channel length cannot exceed 7 characters -- aborting" >&2
        exit 1
fi

if [ $($strings_cmd "$binary" | grep -c "$from_channel") -ne 2 ] ; then
        echo "$from_channel not found twice in ChannelPrefs" >&2
        echo >&2
        $strings_cmd "$binary" >&2
        exit 1
fi
```

When manually executing the commands on the freshly unpacked `ChannelPrefs.framework.tar.xz`, source is found twice, as expected.

[Repeating](https://github.com/Mynacol/nixpkgs-review-gha/actions/runs/26023893428/job/76492151921#step:6:14052) the build leads to the same build failure...
