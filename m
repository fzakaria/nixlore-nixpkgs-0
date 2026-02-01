From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wait_for_text: (option to) print all text found by last OCR attempt after timeout
Date: Sun, 01 Feb 2026 10:47:57 +0000
Message-ID: <485896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485896
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I recently spent a bit of time to figure out that the OCR behind `wait_for_text` detected the word "OSMAnd" in the below screenshot as "OSMANd" (capital "N"). The output from the test was simply "timeout reached; test terminating...". It would be useful if the output included what was found during the last OCR attempt; maybe something like this:
```
Timeout reached while waiting for regex "{escaped regex}" to appear. The last OCR attempt found the following text:
- [list of escaped strings returned by `get_screen_text_variants`]
Test terminating...
```
Update: Based on [this line](https://github.com/NixOS/nixpkgs/blob/c42f42b69275c0950f168a50b1178f2ab4a319ee/nixos/lib/test-driver/src/test_driver/machine/__init__.py#L1022) it looks like this should already be happening. Has there been a regression?

https://github.com/user-attachments/assets/48431bc3-ca04-4a76-8f8c-f05a38b1e98f

Pinging recent editors of the file above: @r-vdp @jpds @tfc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/485896
