From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] veloren: 0.17.0 -> 0.18.0
Date: Mon, 26 Jan 2026 21:53:15 +0000
Message-ID: <484170.c3801934876@nixpkgs.nixlore.dev>
In-Reply-To: <484170@nixpkgs.nixlore.dev>
References: <484170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484170#issuecomment-3801934876
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was exceptionally easy to get it to build this time, but... it doesn't run (eh, eh).
```
PanicHookInfo: panicked at voxygen/src/main.rs:201:23:
Failed to create window!: RenderError("skybox-frag" shader failed to compile with wgpu due to the following error: Validation Error

Caused by:
  In Device::create_shader_module, label = 'skybox-frag'
    
Shader validation error: Function [15] 'smooth_rand' is invalid
    ┌─ skybox-frag:336:1
    │
336 │ vec3 smooth_rand(vec3 pos, float lerp_axis) {
    │ ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ naga::ir::Function [15]
337 │     return vec3(snoise(vec4(pos, lerp_axis)), snoise(vec4(pos + 400.0, lerp_axis)), snoise(vec4(pos + 1000.0, lerp_axis)));
338 │     vec3 r0 = rand_perm_3(vec3(pos.x, pos.y, pos.z) + floor(lerp_axis));
    │               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ naga::ir::Expression [95]
    │
    = Expression not visited by the appropriate statement


      Expression not visited by the appropriate statement
) 
```

I have no idea what this error even mean, so I will probably leave this to someone else.
