From: "hoh" <hoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Request: Nix fetcher fetchFromHuggingFace
Date: Fri, 03 Apr 2026 17:35:19 +0000
Message-ID: <506302.c4184422032@nixpkgs.nixlore.dev>
In-Reply-To: <506302@nixpkgs.nixlore.dev>
References: <506302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/506302#issuecomment-4184422032
X-GitHub-Login: hoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You would still need to patch the libraries to not download on first exec and to look for the model inside stdenv right?

My suggestion would be to also add a wrapper that configures the environment variables accordingly.

I prototyped one:
```nix
    runWithHuggingFaceCache {
      name = "fetchFromHuggingFace-transformers-offline";
      runtimeInputs = [ transformersPython ];
      repositories = [
        self.simple
        self.rootDir
      ];
      command = ''
        python - <<'PY'
        from transformers import AutoModelForCausalLM, AutoTokenizer

        model_id = "${modelId}"
        tokenizer = AutoTokenizer.from_pretrained(model_id)
        model = AutoModelForCausalLM.from_pretrained(model_id)

        inputs = tokenizer("Hello", return_tensors="pt")
        output_ids = model.generate(
            **inputs,
            do_sample=False,
            max_new_tokens=5,
            pad_token_id=tokenizer.eos_token_id,
        )
        generated = tokenizer.decode(output_ids[0], skip_special_tokens=True)

        assert output_ids.shape[1] > inputs["input_ids"].shape[1]
        assert isinstance(generated, str)
        assert generated.strip() != ""
        PY

        touch "$out"
      '';
    };
```
Source: https://github.com/hoh/nixpkgs/blob/49d6c19e89b185c602796578b7a866151b098413/pkgs/build-support/fetchhuggingface/tests.nix#L196-L239

Commit where I use it: https://github.com/hoh/nixpkgs/commit/49d6c19e89b185c602796578b7a866151b098413
