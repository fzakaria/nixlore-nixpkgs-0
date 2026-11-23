From: "FraioVeio" <FraioVeio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Anydesk: 8.1.0 -> 8.1.1, fix build
Date: Mon, 23 Nov 2026 11:09:18 +0000
Message-ID: <591447.r6020613194@nixpkgs.nixlore.dev>
In-Reply-To: <591447@nixpkgs.nixlore.dev>
References: <591447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591447#pullrequestreview-6020613194
X-GitHub-Login: FraioVeio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the PR! The hashes are correct, and dropping the unused `writeShellScript`/`jq` arguments looks good.

A few small things:
1. **Hash format in `pin.json`**: the hashes are in nix-base32 (`sha256:1h8j…`), but `update.sh` writes SRI and the file used SRI before. Please regenerate the pin with `./update.sh` so the next automated update doesn't produce a noisy diff:
   ```json
   "x86_64-linux": "sha256-fYucXuNGRlf99aXJK7PXsbRVNktouLvCpQ+67hmxEsE=",
   "aarch64-linux": "sha256-9t+0nDxclL8RjCMO3jFSSlyRiQvjoYKqqgDVrQanPN8="
   ```

2. **"fix build" / ZHF**: the hash mismatch caused by the re-uploaded 8.1.0 tarballs was already fixed on master in 1d763dfea617, so on top of current master this PR is just a version bump. Also, anydesk is unfree, so Hydra doesn't build it and it isn't a ZHF failure. I'd drop "fix build" from the title and the ZHF reference.

3. **Commit message**: should start with the lowercase attribute name, e.g. `anydesk: 8.1.0 -> 8.1.1`.

4. I think the removal of the unused arguments could go into its own commit (`anydesk: remove unused arguments`) or at least be mentioned in the commit body.
