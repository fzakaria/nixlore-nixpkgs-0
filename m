From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: curl: 8.20 causes 100% CPU consumption in nheko
Date: Fri, 05 Jun 2026 20:59:44 +0000
Message-ID: <525926.c4635483015@nixpkgs.nixlore.dev>
In-Reply-To: <525926@nixpkgs.nixlore.dev>
References: <525926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/525926#issuecomment-4635483015
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you don't want to wait n weeks for staging to be merged and the channel to update:
```nix
  (self: super: {
      curl-fixed = super.curl.overrideAttrs (old: {
        doCheck = false;
        patches = [
          (self.writeText "fix-cpu-usage.patch" ''
            --- a/lib/multi.c
            +++ b/lib/multi.c
            @@ -2703,6 +2703,11 @@ static CURLMcode multi_runsingle(struct Curl_multi *multi,
               Curl_uint32_bset_remove(&multi->dirty, data->mid);
             
               if(data == multi->admin) {
            +#ifdef ENABLE_WAKEUP
            +    /* Consume any pending wakeup signals before processing.
            +     * This is necessary for event based processing. See #21547 */
            +    (void)Curl_wakeup_consume(multi->wakeup_pair, TRUE);
            +#endif
             #ifdef USE_RESOLV_THREADED
                 Curl_async_thrdd_multi_process(multi);
             #endif
          '')
        ];
      });
      coeurl = super.coeurl.override { curl = self.curl-fixed; };
      nheko = super.nheko.override { curl = self.curl-fixed; };
  })

```
