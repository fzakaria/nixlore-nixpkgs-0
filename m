From: "blokyk" <blokyk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fluffychat: 2.9.4 -> 2.11.1
Date: Wed, 28 Oct 2026 01:16:12 +0000
Message-ID: <575985.c6458029726@nixpkgs.nixlore.dev>
In-Reply-To: <575985@nixpkgs.nixlore.dev>
References: <575985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575985#issuecomment-6458029726
X-GitHub-Login: blokyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tebriel i'm okay with using yq-go (though if the argument is about closure size, yq-go surprisingly has a bigger closure than jq!), but i'm pretty sure it doesn't have anything like jq's `--arg`/`--argjson`, tho i might have just missed it. at this point, might as well make a heredoc for the code in `main()` that assembles the json object manually:
```
  cat <<EOF
{
  "$flutter_webrtc_version": {
    "version": "$webrtc_ver",
    "hashes": $(get_all_libwebrtc_hashes "$webrtc_ver")
  }
}
EOF
```
personally i think it's a little ugly but it's far from the end of the world, and it's not like this script is load bearing anyway. but i just want to make sure you're okay with this change
