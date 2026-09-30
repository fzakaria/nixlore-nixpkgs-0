From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.litellm: 1.100.1 -> 1.102.1
Date: Wed, 30 Sep 2026 11:32:51 +0000
Message-ID: <568471.c5910309284@nixpkgs.nixlore.dev>
In-Reply-To: <568471@nixpkgs.nixlore.dev>
References: <568471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568471#issuecomment-5910309284
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem with paperless-ngx is torchcodec:

```
python3.14-torchcodec>
python3.14-torchcodec> -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
python3.14-torchcodec> =========================== short test summary info ============================
python3.14-torchcodec> FAILED test/test_encoders.py::TestEncoder::test_audio_against_cli[to_file-mp3-8000-None-None-asset1] - AssertionError: Tensor-likes are not close!
python3.14-torchcodec> FAILED test/test_encoders.py::TestEncoder::test_audio_against_cli[to_file-mp3-8000-None-0-asset1] - AssertionError: Tensor-likes are not close!
python3.14-torchcodec> FAILED test/test_encoders.py::TestEncoder::test_audio_against_cli[to_file-mp3-8000-1-None-asset1] - AssertionError: Tensor-likes are not close!
python3.14-torchcodec> FAILED test/test_encoders.py::TestEncoder::test_audio_against_cli[to_file-mp3-8000-1-0-asset1] - AssertionError: Tensor-likes are not close!
python3.14-torchcodec> FAILED test/test_encoders.py::TestEncoder::test_audio_against_cli[to_file_like-mp3-8000-None-None-asset1] - AssertionError: Tensor-likes are not close!
python3.14-torchcodec> FAILED test/test_encoders.py::TestEncoder::test_audio_against_cli[to_file_like-mp3-8000-None-0-asset1] - AssertionError: Tensor-likes are not close!
python3.14-torchcodec> FAILED test/test_encoders.py::TestEncoder::test_audio_against_cli[to_file_like-mp3-8000-1-None-asset1] - AssertionError: Tensor-likes are not close!
python3.14-torchcodec> FAILED test/test_encoders.py::TestEncoder::test_audio_against_cli[to_file_like-mp3-8000-1-0-asset1] - AssertionError: Tensor-likes are not close!
python3.14-torchcodec> = 8 failed, 1935 passed, 737 skipped, 1 deselected, 5 warnings in 159.76s (0:02:39) =
```

I merged https://github.com/NixOS/nixpkgs/pull/568426 to fix that
